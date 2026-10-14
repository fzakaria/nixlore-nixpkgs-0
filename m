From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatgpt: avoid ad-hoc sign on darwin
Date: Wed, 14 Oct 2026 03:28:45 +0000
Message-ID: <573865.patch.e7dd69440bf9@nixpkgs.nixlore.dev>
In-Reply-To: <573865@nixpkgs.nixlore.dev>
References: <573865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573865/commits/e7dd69440bf931c1869290ad51d7fae95e59288e
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chatgpt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chatgpt/package.nix b/pkgs/by-name/ch/chatgpt/package.nix
index adb41649dc17..d946b8aab0b8 100644
--- a/pkgs/by-name/ch/chatgpt/package.nix
+++ b/pkgs/by-name/ch/chatgpt/package.nix
@@ -242,11 +242,11 @@ stdenv.mkDerivation (finalAttrs: {
       )}
   '';
 
-  dontStrip = isLinux;
+  dontStrip = true;
   dontPatchELF = isDarwin;
   dontPatchShebangs = isDarwin;
 
-  doInstallCheck = true;
+  doInstallCheck = isLinux;
   nativeInstallCheckInputs = [
     versionCheckHook
     writableTmpDirAsHomeHook
