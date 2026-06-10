From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/polkit: modernize, make pkexec wrapper opt-in
Date: Wed, 10 Jun 2026 20:44:42 +0000
Message-ID: <530106.rc3391395414@nixpkgs.nixlore.dev>
In-Reply-To: <530106.patch.517a082accdd@nixpkgs.nixlore.dev>
References: <530106@nixpkgs.nixlore.dev> <530106.patch.517a082accdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530106#discussion_r3391395414
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
> @@ -6,27 +6,52 @@
> [...]
> +    extraConfig = mkOption {
> +      type = types.lines;
>        default = "";
>        example = ''
>          /* Log authorization checks. */
>          polkit.addRule(function(action, subject) {
> -          // Make sure to set { security.polkit.debug = true; } in configuration.nix
> +          // Make sure to negate --no-debug in services.polkit.extraArgs: { security.polkit.extraArgs = [ ]; }

Nit: May want to keep the log level here
```suggestion
          // Make sure to negate --no-debug in services.polkit.extraArgs: { security.polkit.extraArgs = [ "--log-level=notice" ]; }
```
