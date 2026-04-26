From: "helpimnotdrowning" <helpimnotdrowning@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] powershell: remove preset TERM, no use
Date: Sun, 26 Apr 2026 04:32:08 +0000
Message-ID: <513585.patch.62833e6d841e@nixpkgs.nixlore.dev>
In-Reply-To: <513585@nixpkgs.nixlore.dev>
References: <513585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513585/commits/62833e6d841e0f7d3279b9aa57d97f786520f2e5
X-GitHub-Login: helpimnotdrowning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix NixOS/nixpkgs#499049
---
 pkgs/by-name/po/powershell/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/po/powershell/package.nix b/pkgs/by-name/po/powershell/package.nix
index ea4abdeafd23..3c81960e5eb6 100644
--- a/pkgs/by-name/po/powershell/package.nix
+++ b/pkgs/by-name/po/powershell/package.nix
@@ -76,7 +76,6 @@ stdenv.mkDerivation rec {
     chmod +x $out/share/powershell/pwsh
     wrapProgram $out/share/powershell/pwsh \
       --prefix ${platformLdLibraryPath} : "${lib.makeLibraryPath buildInputs}" \
-      --set TERM xterm \
       --set POWERSHELL_TELEMETRY_OPTOUT 1 \
       --set DOTNET_CLI_TELEMETRY_OPTOUT 1
     cp $out/share/powershell/pwsh $out/bin/pwsh
