From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: init
Date: Tue, 28 Jul 2026 19:12:28 +0000
Message-ID: <540530.rc3668485288@nixpkgs.nixlore.dev>
In-Reply-To: <540530@nixpkgs.nixlore.dev>
References: <540530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540530#discussion_r3668485288
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/noctalia-greeter.nix b/nixos/modules/programs/noctalia-greeter.nix
> @@ -0,0 +1,94 @@
> [...]
> +  options.programs.noctalia-greeter = {
> +    enable = mkEnableOption "Noctalia Greeter, Minimal login greeter for greetd.";
> +
> +    package = mkPackageOption pkgs "noctalia-greeter" { };
> +
> +    greeter-args = mkOption {
> +      description = "Arguments to add to the noctalia-greeter-session invocation.";
> +      type = str;

`greeter-args` should be `greeterArgs` (or `extraArgs`)

more importantly this should be `listOf str` with `optionalString` and `escapeShellArgs` added where the option is used below to prevent `sh` word-splitting, allow mergability, and get rid of the dangling `--`
