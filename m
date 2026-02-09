From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] requiredFile: assert upon sha1 and clean up subsiquintly
Date: Mon, 09 Feb 2026 19:17:51 +0000
Message-ID: <488830.patch.ae7a11560162@nixpkgs.nixlore.dev>
In-Reply-To: <488830@nixpkgs.nixlore.dev>
References: <488830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488830/commits/ae7a11560162f89f486e27b3b42fe3f89c675c0d
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../trivial-builders/default.nix              | 24 ++++++-------------
 1 file changed, 7 insertions(+), 17 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 740f1a92e379..f761be5f5ffa 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -932,6 +932,9 @@ rec {
         message ? null,
         hashMode ? "flat",
       }:
+      assert lib.assertMsg (
+        sha1 == null
+      ) "sha1 is insecure, and collisions can be bought online. Do not use it.";
       assert lib.assertMsg (
         (message != null) || (url != null)
       ) "to help end-users, either `message` or `url` must be set so they can find the required file";
@@ -954,28 +957,15 @@ rec {
               or
                 nix-prefetch-url --type ${hashAlgo} file:///path/to/${name_}
             '';
-        hashAlgo =
-          if hash != null then
-            (builtins.head (lib.strings.splitString "-" hash))
-          else if sha256 != null then
-            "sha256"
-          else
-            "sha1";
-        hashAlgo_ = if hash != null then "" else hashAlgo;
-        hash_ =
-          if hash != null then
-            hash
-          else if sha256 != null then
-            sha256
-          else
-            sha1;
+
+        # If a name is not provided, use the basename of the url
         name_ = if name == null then baseNameOf (toString url) else name;
       in
       {
         name = name_;
         outputHashMode = hashMode;
-        outputHashAlgo = hashAlgo_;
-        outputHash = hash_;
+        outputHashAlgo = if hash != null then "" else "sha256";
+        outputHash = if hash != null then hash else sha256;
         preferLocalBuild = true;
         builder = writeScript "restrict-message" ''
           source ${stdenvNoCC}/setup
