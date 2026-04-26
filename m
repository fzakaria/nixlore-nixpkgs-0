From: "helpimnotdrowning" <helpimnotdrowning@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] powershell: fix crash on `sudo pwsh` while within PowerShell
Date: Sun, 26 Apr 2026 04:32:07 +0000
Message-ID: <513585.patch.1eae57a7fb4f@nixpkgs.nixlore.dev>
In-Reply-To: <513585@nixpkgs.nixlore.dev>
References: <513585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513585/commits/1eae57a7fb4fef9dc73544866534f5b71c676a51
X-GitHub-Login: helpimnotdrowning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix NixOS/nixpkgs#510681
---
 pkgs/by-name/po/powershell/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/powershell/package.nix b/pkgs/by-name/po/powershell/package.nix
index a34c8e700166..ea4abdeafd23 100644
--- a/pkgs/by-name/po/powershell/package.nix
+++ b/pkgs/by-name/po/powershell/package.nix
@@ -74,11 +74,12 @@ stdenv.mkDerivation rec {
     mkdir -p $out/{bin,share/powershell}
     cp -R * $out/share/powershell
     chmod +x $out/share/powershell/pwsh
-    makeWrapper $out/share/powershell/pwsh $out/bin/pwsh \
+    wrapProgram $out/share/powershell/pwsh \
       --prefix ${platformLdLibraryPath} : "${lib.makeLibraryPath buildInputs}" \
       --set TERM xterm \
       --set POWERSHELL_TELEMETRY_OPTOUT 1 \
       --set DOTNET_CLI_TELEMETRY_OPTOUT 1
+    cp $out/share/powershell/pwsh $out/bin/pwsh
 
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
