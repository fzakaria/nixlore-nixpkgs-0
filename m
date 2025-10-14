From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lixPackageSets.git: 2.94.0-pre-20251001_f1ef994f120a -> 2.94.0-pre-20251010_53d172a30838
Date: Tue, 14 Oct 2025 18:38:13 +0000
Message-ID: <452023.patch.fc85f2df19ea@nixpkgs.nixlore.dev>
In-Reply-To: <452023@nixpkgs.nixlore.dev>
References: <452023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452023/commits/fc85f2df19ea659828b1f21c79a014951dac817b
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4c62609f6927e894944a200050f8ac2e8598047f)
---
 pkgs/tools/package-management/lix/default.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index b2959b602be5..a73e5c6f6518 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -245,14 +245,20 @@ lib.makeExtensible (self: {
     attrName = "git";
 
     lix-args = rec {
-      version = "2.94.0-pre-20251001_${builtins.substring 0 12 src.rev}";
+      version = "2.94.0-pre-20251010_${builtins.substring 0 12 src.rev}";
 
       src = fetchFromGitea {
         domain = "git.lix.systems";
         owner = "lix-project";
         repo = "lix";
-        rev = "f1ef994f120a723839a6d837cc2b33914a30a4db";
-        hash = "sha256-Rmq98EchbKygPo+2g0nDsZ7QNMLe+loiMbflV5VKDzc=";
+        rev = "53d172a3083840846043f7579936e0a3e86737e5";
+        hash = "sha256-PPDHXtv6U5oIj8utzIqcH+ZSjMy4vXpv/y8c2I7dZ+g=";
+      };
+
+      cargoDeps = rustPlatform.fetchCargoVendor {
+        name = "lix-${version}";
+        inherit src;
+        hash = "sha256-APm8m6SVEAO17BBCka13u85/87Bj+LePP7Y3zHA3Mpg=";
       };
 
       patches = [
@@ -261,12 +267,6 @@ lib.makeExtensible (self: {
         # Hence reverting the bump for now seems to be the least bad option.
         ./revert-toml11-bump.patch
       ];
-
-      cargoDeps = rustPlatform.fetchCargoVendor {
-        name = "lix-${version}";
-        inherit src;
-        hash = "sha256-APm8m6SVEAO17BBCka13u85/87Bj+LePP7Y3zHA3Mpg=";
-      };
     };
   };
 
