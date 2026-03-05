From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/forgejo.runner: initialize module
Date: Thu, 05 Mar 2026 20:32:39 +0000
Message-ID: <496325.rc2892156231@nixpkgs.nixlore.dev>
In-Reply-To: <496325.patch.f7767d001de0@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev> <496325.patch.f7767d001de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325#discussion_r2892156231
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
> @@ -0,0 +1,289 @@
> [...]
> +
> +    instances = mkOption {
> +      default = { };
> +      description = ''
> +        Forgejo Actions Runner instances.
> +      '';
> +      type = attrsOf (submodule {
> +        options = {

```suggestion
      type = attrsOf (submodule { name, ... }: {
        options = {
```

if you wanted to default the name and allow overriding it. Not sure.
