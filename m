From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drasl: init at 3.4.2
Date: Sat, 17 Jan 2026 09:11:30 +0000
Message-ID: <480696.rc2700797759@nixpkgs.nixlore.dev>
In-Reply-To: <480696.rc2699309294@nixpkgs.nixlore.dev>
References: <480696@nixpkgs.nixlore.dev> <480696.rc2699309294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480696#discussion_r2700797759
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drasl.nix b/nixos/modules/services/web-apps/drasl.nix
> @@ -0,0 +1,140 @@
> [...]
> +    package = lib.mkPackageOption inputs.self.packages.${pkgs.stdenv.hostPlatform.system} "drasl" { };
> +    enableDebug = lib.mkEnableOption "debugging";
> +    settings = lib.mkOption {
> +      type = format.type;
> +      default = { };
> +      description = ''
> +        Configuration for Drasl. See the
> +        [Drasl documentation](https://github.com/unmojang/drasl/blob/master/doc/configuration.md)

That would require disabling meta.buildDocsInSandbox for the module, which comes with a few disadvantages as noted in the NixOS manual.
