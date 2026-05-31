From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Sun, 31 May 2026 20:50:15 +0000
Message-ID: <490985.rc3330913778@nixpkgs.nixlore.dev>
In-Reply-To: <490985.rc2859125737@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.rc2859125737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r3330913778
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -1,168 +1,540 @@
> [...]
> +          Files in this directory matching the glob `_nixos-*` (reserved for Nix-managed dynamic configurations) will be deleted as part of
> +          `systemd-tmpfiles-resetup.service`, _**regardless of their origin.**_.
> +          :::
> +        '';
> +      };
> +      files = mkOption {
> +        type = attrsOf (submodule {
> +          options.settings = mkOption {

What does this accomplish? The only potential use case I can forsee is if someone wants to reference an imperative config file but doesn't want to move it for some reason. In which case they can simply create a symlink in `routing.dir` instead. I don't know how traefik handles symlinks with a missing destination, but my guess would be that it invalidates the entire directory provider. 

The only benefit I can think of would be if the build could somehow validate config files before linking, but I don't think that's possible since they aren't in the nix store. 

If anything, I would add an `options.text`, and make that mutually exclusive.
