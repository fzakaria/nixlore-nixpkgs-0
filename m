From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] actions/install-nix: restrict eval by default
Date: Mon, 10 Nov 2025 14:19:35 +0000
Message-ID: <460358.patch.898e42ca6a92@nixpkgs.nixlore.dev>
In-Reply-To: <460358@nixpkgs.nixlore.dev>
References: <460358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460358/commits/898e42ca6a9292f77943e1a47336a985c82b98ef
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We used to do this for some jobs, which *eval* untrusted code - but it
has been lost along the way. Since these jobs also have access to the
cachix secrets, an attacker could read these at eval time and poison the
cachix cache later on.

Currently, this would likely only allow to bypass other checks, but not
gain elevated privileges - because we recently remove the only job that
ran something cached on cachix with secrets available. Still, this is
serious and likely to lead to more mistakes in the future.
---
 .github/actions/install-nix/action.yml | 9 +++++++--
 .github/workflows/build.yml            | 2 +-
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/.github/actions/install-nix/action.yml b/.github/actions/install-nix/action.yml
index ce1edbf1654e..77b286483527 100644
--- a/.github/actions/install-nix/action.yml
+++ b/.github/actions/install-nix/action.yml
@@ -15,8 +15,13 @@ runs:
   steps:
     - uses: cachix/install-nix-action@456688f15bc354bef6d396e4a35f4f89d40bf2b7 # v31
       with:
-        # Sandbox is disabled on MacOS by default.
-        extra_nix_config: sandbox = true
+        extra_nix_config: |
+          # Filesets access the local path via fetchGit.
+          allowed-uris = git+file://${{ github.workspace }} https://github.com
+          nix-path = workspace=${{ github.workspace }} store=/nix/store
+          restrict-eval = true
+          # Sandbox is disabled on MacOS by default.
+          sandbox = true
 
     - uses: cachix/cachix-action@0fc020193b5a1fa3ac4575aa3a7d3aa6a35435ad # v16
       with:
diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 6d8716320562..5c102b36ff19 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -67,7 +67,7 @@ jobs:
           cachix-name: ${{ vars.CACHIX_NAME }}
           cachix-token: ${{ secrets.CACHIX_AUTH_TOKEN }}
 
-      - run: nix-env --install -f nixpkgs/trusted-pinned -A nix-build-uncached
+      - run: nix-env --option restrict-eval false --install -f nixpkgs/trusted-pinned -A nix-build-uncached
 
       - name: Build shell
         if: contains(matrix.builds, 'shell')
