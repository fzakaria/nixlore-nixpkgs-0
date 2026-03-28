From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Sat, 28 Mar 2026 16:33:43 +0000
Message-ID: <432957.rc3005023276@nixpkgs.nixlore.dev>
In-Reply-To: <432957.rc3004962302@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.rc3004962302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r3005023276
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
> @@ -121,6 +121,10 @@ lib.makeOverridable (
>            (lib.remove null)
>          ];
>        in
> +      assert
> +        args ? name
> +        || (args ? pname && args ? version)
> +        || throw "buildEnv: expects arguments 'pname' and 'version', or 'name'";

> Please test that the hypothesis that it's covered elsewhere is true. 🙂

After removal, `tests.buildenv.testMissingNameThrows` fails to build as `derivationScrict` complains that the attribute `name` is missing. Such error seems not catchable by `builtins.tryEval`.
