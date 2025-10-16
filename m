From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] wayland-bongocat: invoke `bongocat-find-devices` in `installCheckPhase`
Date: Thu, 16 Oct 2025 20:43:32 +0000
Message-ID: <452723.patch.5b3aada8037f@nixpkgs.nixlore.dev>
In-Reply-To: <452723@nixpkgs.nixlore.dev>
References: <452723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452723/commits/5b3aada8037f911a3d6fc225bc25dcbe5b211be0
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this protects against e.g. `bash` being accidentally removed
from `buildInputs` in the future.
---
 pkgs/by-name/wa/wayland-bongocat/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/wa/wayland-bongocat/package.nix b/pkgs/by-name/wa/wayland-bongocat/package.nix
index 6d2c06b1e21d..0626341a23d4 100644
--- a/pkgs/by-name/wa/wayland-bongocat/package.nix
+++ b/pkgs/by-name/wa/wayland-bongocat/package.nix
@@ -54,6 +54,14 @@ stdenv.mkDerivation (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/bongocat-find-devices --help
+
+    runHook postInstallCheck
+  '';
+
   # Package information
   meta = {
     description = "Delightful Wayland overlay that displays an animated bongo cat reacting to keyboard input";
