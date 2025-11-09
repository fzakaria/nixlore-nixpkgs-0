From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sparkle: 1.6.12 -> 1.6.14
Date: Sun, 09 Nov 2025 18:31:06 +0000
Message-ID: <460111.patch.3bb3721c2fd0@nixpkgs.nixlore.dev>
In-Reply-To: <460111@nixpkgs.nixlore.dev>
References: <460111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460111/commits/3bb3721c2fd0b48255006a0f825bf9accb0c9be4
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/sparkle/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/sparkle/package.nix b/pkgs/by-name/sp/sparkle/package.nix
index 5679b347c2ef..913216643e6a 100644
--- a/pkgs/by-name/sp/sparkle/package.nix
+++ b/pkgs/by-name/sp/sparkle/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sparkle";
-  version = "1.6.12";
+  version = "1.6.14";
 
   src =
     let
@@ -40,8 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
     fetchurl {
       url = "https://github.com/xishang0128/sparkle/releases/download/${finalAttrs.version}/sparkle-linux-${finalAttrs.version}-${arch}.deb";
       hash = selectSystem {
-        x86_64-linux = "sha256-jExqA15faSvkjXMAvKMwDwsdBjijG3hOyf0j1J7jH/A=";
-        aarch64-linux = "sha256-1hZa5Dr+Fh9vc+066TNcvgH44Lgx5sebvMKSO+bh9B4=";
+        x86_64-linux = "sha256-F9vk/N2Pgjicn8hpChg7NY/Crlxiaz9c3GKuRJnqE8Y=";
+        aarch64-linux = "sha256-bifIBL893YetyYeAKCWiHHP0mCpM+XOxrXrTdUvI1cU=";
       };
     };
 
@@ -81,7 +81,6 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p $out/bin
-    chmod 0755 opt/sparkle/resources/files/sysproxy
     cp -r opt $out/opt
     substituteInPlace usr/share/applications/sparkle.desktop \
       --replace-fail "/opt/sparkle/sparkle" "sparkle"
