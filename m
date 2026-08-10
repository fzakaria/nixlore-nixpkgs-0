From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix.gc: cleanups
Date: Mon, 10 Aug 2026 07:56:57 +0000
Message-ID: <453642.rc3747627995@nixpkgs.nixlore.dev>
In-Reply-To: <453642.rc3745773399@nixpkgs.nixlore.dev>
References: <453642@nixpkgs.nixlore.dev> <453642.rc3745773399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453642#discussion_r3747627995
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-gc.nix b/nixos/modules/services/misc/nix-gc.nix
> @@ -1,104 +1,101 @@
> [...]
> -          Add a randomized delay before each garbage collection.
> -          The delay will be chosen between zero and this value.
> -          This value must be a time span in the format specified by
> -          {manpage}`systemd.time(7)`
> -        '';
> -      };
> +  options.nix.gc = {
> +    enable = mkEnableOption "" // {

I like the idea of using `enable` instead of `automatic` for consistency, but I can also see how it might be confusing to a new user.

Another option would be to treat Nix store GC as not fundamental to the functioning of Nix, but rather as just another service. So something like `services.nix-store-gc` could work.
