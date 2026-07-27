From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Navidrome: Unable to access library directories outside CWD
Date: Mon, 27 Jul 2026 01:54:19 +0000
Message-ID: <546083.c5086524669@nixpkgs.nixlore.dev>
In-Reply-To: <546083@nixpkgs.nixlore.dev>
References: <546083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546083#issuecomment-5086524669
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossSmyth your workaround is problematic.

`systemd.services.navidrome.serviceConfig.WorkingDirectory = lib.mkForce "/";` This just gives your unit access to the whole filesystem which is obviously not ideal. Instead we need to determine why your `settings.MusicFolder` is unable to be read at startup for the unit.

Can you show me the  non-working systemd unit config?

`systemctl cat navidrome.service`

I'm particularly interested in the `BindReadOnlyPaths=` settings, as the [config](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/audio/navidrome.nix#L193) sets it automatically.

Also tell me about your `/media/lib/music`. 
Is this a mount? 
Are you tying the mount to starting the navidrome unit with before/after/other or is it already established when navidrome starts?

It looks like navidrome defaults to `.` if no folders are specified in its [dir walking function](https://github.com/navidrome/navidrome/blob/ecf606e52320b87d099991f4f3da87913523c303/scanner/walk_dir_tree.go#L20-L22). This is why it's trying to scan `.` (no folder specified) though I don't know how that situation would arise.
