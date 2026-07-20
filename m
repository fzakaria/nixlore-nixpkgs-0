From: "treierxyz" <treierxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocp: init at 3.5.0, ancient: init at 2.3.0
Date: Mon, 20 Jul 2026 14:54:16 +0000
Message-ID: <539709.rc3615223139@nixpkgs.nixlore.dev>
In-Reply-To: <539709.rc3614303375@nixpkgs.nixlore.dev>
References: <539709@nixpkgs.nixlore.dev> <539709.rc3614303375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539709#discussion_r3615223139
X-GitHub-Login: treierxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocp/package.nix b/pkgs/by-name/oc/ocp/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +  cjson,
> +  alsa-lib,
> +  ancient,
> +  unifont,
> +  unifont-csur,
> +  unifont_upper,
> +
> +  withTimidityConf ? true,

I agree that `withDefaultSoundfont` is better. I tried to get custom SoundFonts working through Nix but couldn't find a good solution without having to make patches or upstream changes.

The issue mostly boils down to the selected SoundFonts store path ending up in the user configuration. If the SoundFont gets an update and the Nix store GC-d, the path in the user config won't exist and you will eventually end up having to fix it manually, which I felt wasn't a great solution. You could probably figure out a clean solution with patches but I just didn't have the time nor that great knowledge of C to accomplish this. For now this works as a simple default and the user can still set any SoundFont path they want through the settings, so I feel like it's not very necessary.
