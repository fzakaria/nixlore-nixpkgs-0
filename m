From: "VykosMolt" <illjaesterhazy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] siril: add Python to the runtime PATH
Date: Sat, 05 Sep 2026 11:54:31 +0000
Message-ID: <560193.patch.c664a9b7dd7d@nixpkgs.nixlore.dev>
In-Reply-To: <560193@nixpkgs.nixlore.dev>
References: <560193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560193/commits/c664a9b7dd7d6efa1aae3608568b4c39eb0c542d
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6 Astra)
---
 pkgs/by-name/si/siril/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/si/siril/package.nix b/pkgs/by-name/si/siril/package.nix
index 5781bb7a2700..9648eba92f9b 100644
--- a/pkgs/by-name/si/siril/package.nix
+++ b/pkgs/by-name/si/siril/package.nix
@@ -91,6 +91,10 @@ stdenv.mkDerivation (finalAttrs: {
   # Necessary because project uses default build dir for flatpaks/snaps
   mesonBuildDir = "nixbld";
 
+  preFixup = ''
+    gappsWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ python3 ]})
+  '';
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
