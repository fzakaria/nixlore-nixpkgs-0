From: "EnovaMaker" <EnovaMaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-if-email-exists: init at 0.11.7
Date: Mon, 31 Aug 2026 10:26:00 +0000
Message-ID: <558032.rc3893598880@nixpkgs.nixlore.dev>
In-Reply-To: <558032.rc3891427924@nixpkgs.nixlore.dev>
References: <558032@nixpkgs.nixlore.dev> <558032.rc3891427924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558032#discussion_r3893598880
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/check-if-email-exists/package.nix b/pkgs/by-name/ch/check-if-email-exists/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  env.OPENSSL_NO_VENDOR = 1;
> +
> +  checkFlags = [
> +    "--skip=smtp::tests::should_timeout"
> +    "--skip=tests::test_input_foo_bar_baz"
> +  ];
> +

  Re-tested the amended commit (551378261) — both approvals above predate it,
  so the substituteInPlace and the versionCheckHook haven't been exercised by
  anyone yet.

  Builds, and the hook now passes:

      Successfully managed to find version 0.11.7 in the output of the command
      /nix/store/...-check-if-email-exists-0.11.7/bin/check_if_email_exists --version

  Worth noting the two changes are load-bearing for each other: the hook alone
  would have failed this package, since upstream's `cli/Cargo.toml` still says
  0.11.6 inside the v0.11.7 tag. With the substituteInPlace in front of it the
  combination is a genuine regression guard — it will catch exactly this the
  next time upstream forgets to bump.
