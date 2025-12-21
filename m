From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create bore nixos module
Date: Sun, 21 Dec 2025 00:21:09 +0000
Message-ID: <472353.rc2637452117@nixpkgs.nixlore.dev>
In-Reply-To: <472353.r3601373867@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev> <472353.r3601373867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353#discussion_r2637452117
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bore/server/default.nix b/nixos/modules/services/networking/bore/server/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  };
> +
> +  config =
> +    let
> +      enabledServices = lib.filterAttrs (_: v: v.enable) cfg.servers;
> +    in
> +    {
> +      systemd.services = lib.mapAttrs' (name: value: {

These "server" definitions look almost identical to the "local" definitions.

Overall, I'm not sure there's a good reason to keep `local/default.nix` and `server.default.nix` as separate files.

Would it be worth defining them in a common place, e.g. using a helper function or by combining both into a single definition?
