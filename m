From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] fetchPnpmDeps: Only use SRI hashes
Date: Thu, 05 Feb 2026 22:16:40 +0000
Message-ID: <487443.patch.ee79f73447b3@nixpkgs.nixlore.dev>
In-Reply-To: <487443@nixpkgs.nixlore.dev>
References: <487443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487443/commits/ee79f73447b39b15dbfef4b2ce0c24bd0dff5b49
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node/fetch-pnpm-deps/pnpm-fetch-deps.nix     | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-fetch-deps.nix b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-fetch-deps.nix
index bb7542091d41..92be8beeb0fb 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-fetch-deps.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-fetch-deps.nix
@@ -43,15 +43,6 @@ lib.extendMkDerivation {
       ...
     }@args:
     let
-      hash' =
-        if hash != "" then
-          { outputHash = hash; }
-        else
-          {
-            outputHash = "";
-            outputHashAlgo = "sha256";
-          };
-
       filterFlags = lib.map (package: "--filter=${package}") pnpmWorkspaces;
     in
     # pnpmWorkspace was deprecated, so throw if it's used.
@@ -189,6 +180,9 @@ lib.extendMkDerivation {
       dontConfigure = true;
       dontBuild = true;
       outputHashMode = "recursive";
-    }
-    // hash';
+
+      # Only use sha256 SRI hashes
+      outputHashAlgo = null;
+      outputHash = if hash != "" then hash else lib.fakeHash;
+    };
 }
