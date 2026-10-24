From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-lpmd: init at 0.1.0-unstable-2026-09-16
Date: Sat, 24 Oct 2026 16:33:51 +0000
Message-ID: <506626.rc4367745731@nixpkgs.nixlore.dev>
In-Reply-To: <506626.patch.b5ff83e0a2ac@nixpkgs.nixlore.dev>
References: <506626@nixpkgs.nixlore.dev> <506626.patch.b5ff83e0a2ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506626#discussion_r4367745731
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/intel-lpmd.nix b/nixos/modules/services/hardware/intel-lpmd.nix
> @@ -0,0 +1,135 @@
> [...]
> +{
> +  options = {
> +    services.intel-lpmd = {
> +      enable = lib.mkEnableOption "Intel's low power mode daemon";
> +      package = lib.mkPackageOption pkgs "intel-lpmd" { };
> +
> +      configOverrides = lib.mkOption {
> +        type = lib.types.attrsOf (lib.types.either lib.types.int lib.types.str);

```suggestion
        type = with lib.types; attrsOf (either int str);
```
