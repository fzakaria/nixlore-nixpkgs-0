From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] importNpmLock: correctly handle more dist tags than just "latest"
Date: Sun, 02 Aug 2026 09:34:25 +0000
Message-ID: <548376.patch.5666445319fa@nixpkgs.nixlore.dev>
In-Reply-To: <548376@nixpkgs.nixlore.dev>
References: <548376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548376/commits/5666445319fa3780ff3cb8289f0ad26decb739d8
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discovered while trying to package https://github.com/membermatters/membermatters (out of tree)
where its dependency on @intlify/message-compiler failed.
---
 pkgs/build-support/node/import-npm-lock/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/node/import-npm-lock/default.nix b/pkgs/build-support/node/import-npm-lock/default.nix
index e52f10a9cd40..e2f853d24e37 100644
--- a/pkgs/build-support/node/import-npm-lock/default.nix
+++ b/pkgs/build-support/node/import-npm-lock/default.nix
@@ -21,6 +21,11 @@ let
   getName = package: package.name or "unknown";
   getVersion = package: package.version or "0.0.0";
 
+  isDistTag =
+    constraint:
+    match "[a-zA-Z][a-zA-Z0-9._-]*" constraint != null
+    && match "[vxX][0-9xX.].*|[xX]" constraint == null;
+
   # Fetch a module from package-lock.json -> packages
   fetchModule =
     {
@@ -108,8 +113,8 @@ lib.fix (self: {
           # Substitute the constraint with the version of the dependency from the top-level of package-lock.
           if
             (
-              # if the version is `latest`
-              version == "latest"
+              # if the version is a dist tag
+              isDistTag version
               ||
                 # Or if it's a github reference
                 matchGitHubReference version != null
