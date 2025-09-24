From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Wed, 24 Sep 2025 13:33:16 +0000
Message-ID: <445583.rc2375823499@nixpkgs.nixlore.dev>
In-Reply-To: <445583.patch.d1a084e77792@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.patch.d1a084e77792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2375823499
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ringboard.nix b/nixos/modules/services/misc/ringboard.nix
> @@ -0,0 +1,64 @@
> [...]
> +      serviceConfig = {
> +        Type = "exec";
> +        Restart = "on-failure";
> +        Slice = "ringboard.slice";
> +      };
> +    };
> +
> +    systemd.user.slices.ringboard = {

It's probably not a big deal, but maybe this should be a subslice of `session.slice`? (see https://www.freedesktop.org/software/systemd/man/latest/systemd.special.html#Special%20User%20Slice%20Units). I suppose it would have to be renamed `slices.session-ringboard`.

I see upstream uses `ringboard.slice`, so either one is probably fine, feel free to just mark as resolved if you're not interested.
