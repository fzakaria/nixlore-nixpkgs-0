From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/hysteria: init
Date: Sat, 30 May 2026 08:59:59 +0000
Message-ID: <521877.rc3328487738@nixpkgs.nixlore.dev>
In-Reply-To: <521877.patch.02ce1b0dd607@nixpkgs.nixlore.dev>
References: <521877@nixpkgs.nixlore.dev> <521877.patch.02ce1b0dd607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521877#discussion_r3328487738
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hysteria.nix b/nixos/modules/services/networking/hysteria.nix
> @@ -0,0 +1,108 @@
> [...]
> +in
> +{
> +  meta = with lib.maintainers; {
> +    maintainers = [ blaobla ];
> +  };
> +
> +  options = {
> +    services.hysteria = with lib; {

`with lib;` is discouraged, see https://github.com/NixOS/nixpkgs/issues/208242
```suggestion
  options.services.hysteria = {
```
consider using

```nix
  inherit (lib) mkEnableOption mkPackageOption mkOption types;
```
in the local variables on top of the file, right beside `cfg`
