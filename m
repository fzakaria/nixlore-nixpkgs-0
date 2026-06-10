From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/polkit: modernize, make pkexec wrapper opt-in
Date: Wed, 10 Jun 2026 20:42:47 +0000
Message-ID: <530106.rc3391385182@nixpkgs.nixlore.dev>
In-Reply-To: <530106.patch.45d40120be49@nixpkgs.nixlore.dev>
References: <530106@nixpkgs.nixlore.dev> <530106.patch.45d40120be49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530106#discussion_r3391385182
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/run0.nix b/nixos/modules/security/run0.nix
> @@ -27,26 +36,45 @@ in
> [...]
> +  config = mkMerge [
> +    {
> +      # Late introduction of the enable toggle, this should help during migration.
> +      # TODO: Remove after 26.11 release
> +      assertions = [
> +        {
> +          assertion = !cfg.wheelNeedsPassword -> cfg.enable;
> +          message = "`security.run0.wheelNeedsPassword` depends on `security.run0.enable`, which is disabled.";

I don't quite like this throw message. `wheelNeedsPassword` defaults to true, and that default does *not* depend on `security.run0.enable`.

Maybe:
```suggestion
          message = "`security.run0.enable` is currently disabled, but is required for the `security.run0.wheelNeedsPassword` option to take effect";
```
I am not entirely sold on that wording either. And certainly more a nit than anything, the approach here is precisely what i imagined.
