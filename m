From: "helpimnotdrowning" <helpimnotdrowning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: powershell: crash on `sudo pwsh`, "Couldn't find a valid ICU package installed on the system"
Date: Thu, 16 Apr 2026 19:18:56 +0000
Message-ID: <510681.c4262784369@nixpkgs.nixlore.dev>
In-Reply-To: <510681@nixpkgs.nixlore.dev>
References: <510681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510681#issuecomment-4262784369
X-GitHub-Login: helpimnotdrowning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I start this process from within Powershell, this error occurs (as it was set as my $env:SHELL and Konsole profile command). Trying `sudo pwsh` from bash (for example) does not cause this error. Going from `bash` -> `pwsh` -> `sudo pwsh` will also cause this error.

I _believe_ this happens because bash resolves `pwsh` to `/run/current-system/sw/bin/pwsh`, the wrapper script that sets all the LD stuff. Powershell, however, resolves `pwsh` to the absolute `/nix/store/66b3aj87b21y7f7hlvks43irhlwgry4d-powershell-7.6.0/share/powershell/pwsh`, without the wrapper. When trying to launch `sudo pwsh`, it does not go through the wrapper and misses the preload library stuff.
