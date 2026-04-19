From: "helpimnotdrowning" <helpimnotdrowning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: powershell: crash on `sudo pwsh`, "Couldn't find a valid ICU package installed on the system"
Date: Sun, 19 Apr 2026 06:00:46 +0000
Message-ID: <510681.c4275295841@nixpkgs.nixlore.dev>
In-Reply-To: <510681@nixpkgs.nixlore.dev>
References: <510681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510681#issuecomment-4275295841
X-GitHub-Login: helpimnotdrowning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, this might be default behaviour, on my Debian machine the PATH is
```
/opt/microsoft/powershell/7
/home/helpimnotdrowning/.local/bin/bin
/home/helpimnotdrowning/.local/bin
/usr/local/bin
/usr/bin
/bin
/usr/local/games
/usr/games
```
---
this seems to be due to these lines in the source:
https://github.com/PowerShell/PowerShell/blob/6cc1e7071d40162e01fd2b47f6c33a02c0d046e6/src/Microsoft.PowerShell.ConsoleHost/host/msh/ConsoleHost.cs#L121-L146

where `PSHOME` (`/nix/store/...-powershell-7.6.0/share/powershell`) is prepended to the `PATH` at startup. unless this is patched out I don't think there's another around this?
