From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/polkit: modernize, make pkexec wrapper opt-in
Date: Wed, 10 Jun 2026 19:02:30 +0000
Message-ID: <530106.rc3390829387@nixpkgs.nixlore.dev>
In-Reply-To: <530106.rc3390448759@nixpkgs.nixlore.dev>
References: <530106@nixpkgs.nixlore.dev> <530106.rc3390448759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530106#discussion_r3390829387
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/run0.nix b/nixos/modules/security/run0.nix
> @@ -18,7 +24,11 @@ let
>  in
>  {
>    options.security.run0 = {
> -    wheelNeedsPassword = lib.mkOption {
> +    enable = mkEnableOption "support for run0" // {
> +      default = true;
> +    };

>  Making it opt-in is a breaking change for users coming from 26.05.

I don't think this is true really. The module did not itself set `security.polkit.enable`, meaning we are not required to default-enable polkit now. What the module did do is offer a shim, and offer passwordless wheel. I would suggest adding assertions for passwordless wheel or shim to throw if run0 module is not enabled, and make the run0 module default disabled. Lack of polkit is not an issue (run0 users needed to enable polkit explicitly themselves before), and the other two options actually doing anything would throw.

The module did not have a global guard, but by default it did straight nothing. So we can't take functionality away either if we make it opt-in.
