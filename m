From: "helpimnotdrowning" <helpimnotdrowning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: powershell: crash on `sudo pwsh`, "Couldn't find a valid ICU package installed on the system"
Date: Fri, 24 Apr 2026 19:34:18 +0000
Message-ID: <510681.c4315764579@nixpkgs.nixlore.dev>
In-Reply-To: <510681@nixpkgs.nixlore.dev>
References: <510681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510681#issuecomment-4315764579
X-GitHub-Login: helpimnotdrowning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this the correct way to accomplish this? It fixes the issue, but I'm a bit new and not sure if there's a more "Nix" way to do this.

```diff
diff --git a/pkgs/by-name/po/powershell/package.nix b/pkgs/by-name/po/powershell/package.nix
index a34c8e700166..8e97d15d4c01 100644
--- a/pkgs/by-name/po/powershell/package.nix
+++ b/pkgs/by-name/po/powershell/package.nix
@@ -73,12 +73,14 @@ stdenv.mkDerivation rec {
 
     mkdir -p $out/{bin,share/powershell}
     cp -R * $out/share/powershell
-    chmod +x $out/share/powershell/pwsh
-    makeWrapper $out/share/powershell/pwsh $out/bin/pwsh \
+    mv $out/share/powershell/pwsh $out/share/powershell/.pwsh-wrapped
+    chmod +x $out/share/powershell/.pwsh-wrapped
+    makeWrapper $out/share/powershell/.pwsh-wrapped $out/bin/pwsh \
       --prefix ${platformLdLibraryPath} : "${lib.makeLibraryPath buildInputs}" \
       --set TERM xterm \
       --set POWERSHELL_TELEMETRY_OPTOUT 1 \
       --set DOTNET_CLI_TELEMETRY_OPTOUT 1
+    cp $out/bin/pwsh $out/share/powershell
 
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
```

additionally,
1. would it be okay to remove the `--set TERM` (#499049)? I also noticed that it seems to only remove the ability to present more colors
2. the `$PROFILE.AllUsersAllHosts` file is kept in the store, making it unwriteable. I am currently pulling it out with an overlay like this:
```nix
	__pwsh_profile = pkgs.writeText "FIRST" ''
		# this file is managed by Nix
		# see the below file vv to make edits
		. /etc/net.helpimnotdrowning/pwsh/profile.ps1
	'';
	__version = "7.6.0";
	
	powershellOverlay = final: prev: {
		powershell = prev.powershell.overrideAttrs(old: rec {
			version = __version;
			passthru.shellPath = old.passthru.shellPath;
			passthru.sources.x86_64-linux = prev.fetchurl {
				url = "https://github.com/PowerShell/PowerShell/releases/download/v${__version}/powershell-${__version}-linux-x64.tar.gz";
				hash = "sha256-BFF0cs9X1/nL2TiX2pvtRnxzymBjwp12VevCCqHWAj8=";
			};

			src = passthru.sources.x86_64-linux;

			postInstall = (old.postInstall or "") + ''
				install -Dm444 ${__pwsh_profile} $out/share/powershell/profile.ps1
			'';
		});
	};
```
, would it be alright to mainline something like this? i'm not sure where the correct place for the profile file would actually be, something like `/etc/powershell/profile.ps1`?
3. PowerShell also has the ability to make arbitrary per-host (hosting application) profiles in the read-only $PSHOME, like `$ShellId_profile.ps1` (ex `Microsoft.PowerShell_profile.ps1` and `Microsoft.VSCode_profile.ps1`). I'm pretty sure these are rarely used anyways so it's low-priority, but is there a way to make these writeable as well? IMO this sounds like it would need an upstream change or a patch...
