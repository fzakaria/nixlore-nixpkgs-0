From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordvpn: init at 5.2.0, maintainers: add different-error
Date: Sat, 10 Jan 2026 04:43:40 +0000
Message-ID: <477174.c3731820311@nixpkgs.nixlore.dev>
In-Reply-To: <477174@nixpkgs.nixlore.dev>
References: <477174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477174#issuecomment-3731820311
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this along with the networking service module from https://github.com/NixOS/nixpkgs/pull/406725 :

- compilation took a lot longer than before, not sure I incorporated it into my local config correctly.
  - perhaps it because I need this to nix compile locally? Probably wrong.

```diff
-          extraPreBuild + (old.preBuild or "");
+          extraPreBuild + (if old ? preBuild then old.preBuild else "");
```

- had to `sudo systemctl stop nordvpnd.service` and wipe `/var/lib/nordvpn/data` to switch to this branch
- CLI works fine for login and connecting to servers
- GUI no longer installs a desktop icon
  - had to launch system tray manually via `systemctl start --user norduserd.service`
  - system tray menu otherwise works as expected
- Desktop notifications for connect and disconnections working as expected
- tested VPN protocols via GUI: NordLynx, OpenVPN (TCP) and (UDP) look to be working
  - but NordWhisper would not toggle: "Something went wrong. Please try again." when selected
