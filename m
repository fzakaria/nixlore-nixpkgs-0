From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordvpn: init at 5.2.0, maintainers: add different-error
Date: Sat, 10 Jan 2026 18:44:24 +0000
Message-ID: <477174.c3733364737@nixpkgs.nixlore.dev>
In-Reply-To: <477174@nixpkgs.nixlore.dev>
References: <477174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477174#issuecomment-3733364737
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>       * perhaps it because I need this to nix compile locally? Probably wrong.
> ```diff
> -          extraPreBuild + (old.preBuild or "");
> +         extraPreBuild + (if old ? preBuild then old.preBuild else "");
> ```
Thanks for pointing this out. I think the `old.preBuild` is standard and should exist. Regardless, this critique is out-of-scope of this PR which does not include the referenced module.

>     * had to `sudo systemctl stop nordvpnd.service` and wipe `/var/lib/nordvpn/data` to switch to this branch

I had to do this once before because of the salt removal from previous iterations of this package. New consumers needn't do this. And once again, the module is out of scope of this PR.

>     * GUI no longer installs a desktop icon

I've fixed this now, ty.

>       * had to launch system tray manually via `systemctl start --user norduserd.service`

If you use the standalone package and call `sudo nordvpnd` in the terminal, then `nordvpnd` would've spawned `norduserd` processes on its own.

>       * but NordWhisper would not toggle: "Something went wrong. Please try again." when selected
`nordwhisper` (specifically `libquench`) as I understand it is closed source.
