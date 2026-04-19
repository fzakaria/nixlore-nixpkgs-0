From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: Add extra required features
Date: Sun, 19 Apr 2026 15:30:42 +0000
Message-ID: <511413.rc3107058607@nixpkgs.nixlore.dev>
In-Reply-To: <511413.patch.1ecef5cad6dd@nixpkgs.nixlore.dev>
References: <511413@nixpkgs.nixlore.dev> <511413.patch.1ecef5cad6dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511413#discussion_r3107058607
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
> @@ -31,6 +32,27 @@ let
> [...]
> +        description = ''
> +          Add additional features like e.g. `cuda` if the test requires specialized nix builders.
> +        '';
> +      };
> +
> +      requireDevNetSandbox = mkOption {
> +        type = types.bool;
> +        default = true;

This is a bit confusing. The option `requireDevNetSandbox` defaults to true. It creates the impression that all tests require devNetSandbox by default. 

This option is only about enabling/disabling the __check__ whether devNetSandbox may be required. Maybe renaming this to `ignoreDevNetSandboxCheck` makes it easier to understand.
