From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/river: init, kwm: init at 0.3.0, kwim: init at 0.2.0
Date: Sun, 11 Oct 2026 00:04:35 +0000
Message-ID: <550395.rc4239663231@nixpkgs.nixlore.dev>
In-Reply-To: <550395.patch.f584f3e323f6@nixpkgs.nixlore.dev>
References: <550395@nixpkgs.nixlore.dev> <550395.patch.f584f3e323f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550395#discussion_r4239663231
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/river.nix b/nixos/modules/programs/wayland/river.nix
> @@ -96,8 +82,21 @@ in
> [...]
> +      {
> +        programs.uwsm = {
> +          enable = lib.mkDefault cfg.withUWSM;
> +          waylandCompositors = {
> +            river = {
> +              prettyName = lib.mkDefault "River";
> +              comment = lib.mkDefault "River compositor managed by UWSM";
> +              binPath = lib.mkDefault "/run/current-system/sw/bin/river";

```suggestion
              binPath = lib.mkDefault (lib.getExe cfg.package);
```

To follow/honour the configured package directly (unless there's something I'm missing here)
