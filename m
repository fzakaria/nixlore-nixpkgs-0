From: "SUPERCILEX" <SUPERCILEX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Wed, 01 Oct 2025 01:42:07 +0000
Message-ID: <445583.rc2393263010@nixpkgs.nixlore.dev>
In-Reply-To: <445583.rc2393110450@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.rc2393110450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2393263010
X-GitHub-Login: SUPERCILEX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ringboard.nix b/nixos/modules/services/misc/ringboard.nix
> @@ -0,0 +1,79 @@
> [...]
> +      serviceConfig = {
> +        Type = "exec";
> +        ExecStart = "${cfg.waylandPackage}/bin/ringboard-wayland";
> +        Restart = "on-failure";
> +        Slice = "session-ringboard.slice";
> +      };
> +      environment.RUST_LOG = "trace";
> +    };

I think you would end up with duplicate entries. I don't have a strong opinion here, but as @magnetophon pointed out it's possible for the same user have both an X11 login and a wayland login. So maybe it's nice to be able to have both services around? Though it would be sad if users can easily shoot themselves in the foot.
