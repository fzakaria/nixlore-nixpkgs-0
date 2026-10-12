From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/48] lix: rely on Python environment splicing
Date: Mon, 12 Oct 2026 05:03:46 +0000
Message-ID: <573073.patch.ae733403801f@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/ae733403801f70580bfbb6ad8693796f6239e70c
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/lix/common-lix.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
index 084a511858a9..cd111db8b295 100644
--- a/pkgs/tools/package-management/lix/common-lix.nix
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -71,7 +71,7 @@ assert lib.assertMsg (
   rust-cbindgen,
   toml11,
   pegtl,
-  buildPackages,
+  python3,
   pkg-config,
   rapidcheck,
   sqlite,
@@ -231,8 +231,7 @@ stdenv.mkDerivation (finalAttrs: {
   dontUseCmakeConfigure = true;
 
   nativeBuildInputs = [
-    # python3.withPackages does not splice properly, see https://github.com/NixOS/nixpkgs/issues/305858
-    (buildPackages.python3.withPackages (
+    (python3.withPackages (
       p:
       [ p.python-frontmatter ]
       ++ lib.optionals (lib.versionOlder version "2.94") [ p.toml ]
