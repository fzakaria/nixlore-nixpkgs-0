From: "L-Trump" <ltrump@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] easytier: 2.4.4 -> 2.4.5
Date: Fri, 26 Sep 2025 12:52:32 +0000
Message-ID: <446341.patch.1b785151742b@nixpkgs.nixlore.dev>
In-Reply-To: <446341@nixpkgs.nixlore.dev>
References: <446341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446341/commits/1b785151742b4c6fb828aa09e7a240e191b4c6dc
X-GitHub-Login: L-Trump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easytier/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ea/easytier/package.nix b/pkgs/by-name/ea/easytier/package.nix
index 8b7e32d5ef52..b81ca34bac16 100644
--- a/pkgs/by-name/ea/easytier/package.nix
+++ b/pkgs/by-name/ea/easytier/package.nix
@@ -12,24 +12,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "easytier";
-  version = "2.4.4";
+  version = "2.4.5";
 
   src = fetchFromGitHub {
     owner = "EasyTier";
     repo = "EasyTier";
     tag = "v${version}";
-    hash = "sha256-89uRsLeSNR2I+QX0k1VJ0sMrUYLbApEJClk3aFr0faY=";
+    hash = "sha256-vGQHrpImPMF44LXVnKRpj47Nr534wTlVZJiBDm4GkGs=";
   };
 
-  # remove if rust 1.89 merged
-  postPatch = ''
-    substituteInPlace easytier/Cargo.toml \
-      --replace-fail 'rust-version = "1.89.0"' ""
-    substituteInPlace easytier-rpc-build/Cargo.toml \
-      --replace-fail 'rust-version = "1.89.0"' ""
-  '';
-
-  cargoHash = "sha256-rioo3Eg5xGg4PI4beXWheeymVNq+zZP9uhbfU584u0g=";
+  cargoHash = "sha256-B9GkvSXyZXTBsnV7wbipjdZ0EkVrL/aw8Ff7uUvfKPo=";
 
   nativeBuildInputs = [
     protobuf
