From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lib/testing: add separate configuration option for composability
Date: Mon, 21 Jul 2025 20:28:05 +0000
Message-ID: <427207.rc2220243602@nixpkgs.nixlore.dev>
In-Reply-To: <427207@nixpkgs.nixlore.dev>
References: <427207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427207#discussion_r2220243602
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/test-configuration.nix b/nixos/lib/testing/test-configuration.nix
> @@ -0,0 +1,23 @@
> [...]
> +  inherit (lib) mkOption types;
> +in
> +{
> +  options.configuration = mkOption {
> +    description = "Additional configuration to be passed to the test";
> +    default = { };
> +    type = types.attrsOf (
> +      types.submodule (

```suggestion
      types.deferredModule {
```

```suggestion
      types.deferredModuleWith { staticModules = [ ]; }
```
or if you really want to make sure it's nixos:
```suggestion
      types.deferredModuleWith { staticModules = [ { _class = "nixos"; } ]; }
```
