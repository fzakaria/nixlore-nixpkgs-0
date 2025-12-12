From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: add hardware transcode options to module
Date: Fri, 12 Dec 2025 03:47:13 +0000
Message-ID: <457987.c3644784753@nixpkgs.nixlore.dev>
In-Reply-To: <457987@nixpkgs.nixlore.dev>
References: <457987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457987#issuecomment-3644784753
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First off: Those tests are awesome! I mostly assumed it would be too much work to actually exercise jellyfin hwaccel in a nixos test, but you were able to do it just fine. This gives me high confidence that this will work.

**There's one blocker, and this definitely shouldn't be merged until it's fixed**: as currently written this will backup once, and then overwrite that backup once the jellyfin service starts a second time

But also I had a lot of tweaks I thought this deserved and started working on it in my own fork: https://github.com/shelvacu-forks/nixpkgs/commits/pr-457987/

In no particular order:
- Append a date to the config backup so it doesn't overwrite anything.
- Use `--no-clobber` and `--update=none-fail` to make sure we don't overwrite something by accident
- Putting things in `/etc/jellyfin` is too risky; I think it's very likely that someone put their `configDir` there, and it would config
- Taking only the first element of `devices` is bad, particularly if undocumented. But there's no reason to have more than one device anyways (you can't give jellyfin more than one), so just change `devices`:`listOf str` to `device`:`nullOr str`. For obscure configs, people can still add to `systemd.services.jellyfin.serviceConfig.DeviceAllow`.
- `videotoolbox` shouldn't be allowed in `hardwareAcceleration.type` because it's MacOS-only. The correct name for v4l2 is `v4l2m2m`, not `V4L2`
- `hardwareDecodingCodecs` and `hardwareEncodingCodecs` should be attrsets of bools, not lists. There is no ordering, and having a value of `[ "h264" "h264" ]` doesn't make any sense. This also makes overriding easier.
- `escapeXML` and `boolStr` have versions that already exist in `lib`, no need to re-implement
- `copyEncodingConfig` should not need root.
- If `ExecStartPre` is just a script, then we can use `systemd.services.<name>.preStart`
- `PrivateDevices` still needs to default to `false` when `!cfg.hardwareAcceleration` for backwards compat; People likely have hardware-accelerated encoding setup but not thru nix
- We need to squash the commits into one before this can be merged.
