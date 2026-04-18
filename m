From: "helpimnotdrowning" <helpimnotdrowning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: powershell: crash on `sudo pwsh`, "Couldn't find a valid ICU package installed on the system"
Date: Sat, 18 Apr 2026 05:00:59 +0000
Message-ID: <510681.c4272777334@nixpkgs.nixlore.dev>
In-Reply-To: <510681@nixpkgs.nixlore.dev>
References: <510681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510681#issuecomment-4272777334
X-GitHub-Login: helpimnotdrowning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `bin/pwsh` is wrapped, but programs launched from within PowerShell are finding `pwsh` in `share/powershell/pwsh`, which is the plain unwrapped executable.

PowerShell reports its PATH as (split on `:`)
```
/nix/store/kyv50kgawwayfgb9ghgrqwcb7vbjgyka-powershell-7.6.0/share/powershell
/run/wrappers/bin
/home/helpimnotdrowning/.nix-profile/bin
/nix/profile/bin
/home/helpimnotdrowning/.local/state/nix/profile/bin
/etc/profiles/per-user/helpimnotdrowning/bin
/nix/var/nix/profiles/default/bin
/run/current-system/sw/bin
```
