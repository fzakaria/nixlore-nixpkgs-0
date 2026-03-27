From: "Charlie" <dev@charlie83.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] river: Add missing session .desktop file
Date: Fri, 27 Mar 2026 13:21:00 +0000
Message-ID: <504100.patch.6d8602e8ee84@nixpkgs.nixlore.dev>
In-Reply-To: <504100@nixpkgs.nixlore.dev>
References: <504100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504100/commits/6d8602e8ee84ff724e222d2bc625d59d4ecdcc59
X-GitHub-Login: Charlie-83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/river/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ri/river/package.nix b/pkgs/by-name/ri/river/package.nix
index 1cc925fc1d17..cae1a65d716d 100644
--- a/pkgs/by-name/ri/river/package.nix
+++ b/pkgs/by-name/ri/river/package.nix
@@ -75,6 +75,10 @@ stdenv.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "-version";
 
+  postInstall = ''
+    install contrib/river.desktop -Dt $out/share/wayland-sessions
+  '';
+
   passthru = {
     providedSessions = [ "river" ];
     updateScript = ./update.sh;
