From: "Michael Schneider" <michael@m1-s.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github/workflows: build nixos manual on PRs targeting staging-nixos
Date: Tue, 14 Apr 2026 09:52:11 +0000
Message-ID: <509875.patch.da6b84dbdc27@nixpkgs.nixlore.dev>
In-Reply-To: <509875@nixpkgs.nixlore.dev>
References: <509875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509875/commits/da6b84dbdc276815bf3d3dadd6998f5700549b42
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/build.yml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index bf48232c15c8..4aa2f898c49e 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -85,7 +85,9 @@ jobs:
       - name: Build NixOS manual
         if: |
           contains(matrix.builds, 'manual-nixos') && !cancelled() &&
-          contains(fromJSON(inputs.baseBranch).type, 'primary')
+          (contains(fromJSON(inputs.baseBranch).type, 'primary')
+            || startsWith(fromJSON(inputs.baseBranch).branch, 'staging-nixos')
+          )
         run: nix-build-uncached nixpkgs/untrusted/ci --arg nixpkgs ./nixpkgs/untrusted-pinned -A manual-nixos --out-link nixos-manual
 
       - name: Build Nixpkgs manual
