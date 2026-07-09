From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autopush-rs: init at 1.81.3
Date: Thu, 09 Jul 2026 12:42:01 +0000
Message-ID: <520214.rc3551632870@nixpkgs.nixlore.dev>
In-Reply-To: <520214.patch.129bbf2f8ed5@nixpkgs.nixlore.dev>
References: <520214@nixpkgs.nixlore.dev> <520214.patch.129bbf2f8ed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520214#discussion_r3551632870
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autopush-rs/service-autoendpoint.nix b/pkgs/by-name/au/autopush-rs/service-autoendpoint.nix
> @@ -0,0 +1,98 @@
> [...]
> +  cfg = config.autoendpoint;
> +  tomlFmt = pkgs.formats.toml { };
> +in
> +{
> +  _class = "service";
> +  options = {
> +    package = lib.mkPackageOption pkgs "autopush-rs.out" { };
> +    autoendpoint = {

shouldn't package be under  `autoendpoint`?

```suggestion
    autoendpoint = {
        package = lib.mkPackageOption pkgs "autopush-rs.out" { };
```

otherwise, https://search.nixos.org doesn't have the best UX

see https://search.nixos.org/options?channel=unstable&query=auto&source=modular_service
`package` is listed without reference to which service unless you click and read which module is from, also clicking to see details opens the 2 `package` entry since they collide
