From: "LisaScheers" <LisaScheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: 2025.12.6 -> 2026.5.3
Date: Tue, 23 Jun 2026 23:38:15 +0000
Message-ID: <523484.rc3463588919@nixpkgs.nixlore.dev>
In-Reply-To: <523484.rc3456446353@nixpkgs.nixlore.dev>
References: <523484@nixpkgs.nixlore.dev> <523484.rc3456446353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523484#discussion_r3463588919
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -548,7 +473,36 @@ let
> [...]
> +
> +    buildInputs = [ python ];
> +
> +    env = {
> +      AWS_LC_FIPS_SYS_CC = lib.getExe clang;
> +      AWS_LC_FIPS_SYS_CXX = "${clang}/bin/clang++";
> +      CC = lib.getExe clang;
> +      CXX = "${clang}/bin/clang++";

I checked this with the default stdenv compiler. It gets through most of the Rust build, but `aws-lc-fips-sys` fails during the FIPS delocation step when built with GCC:

```error while processing ".section .data.rel.ro.local,\"aw\"": ".data section found in module"```

Using `clangStdenv` avoids that failure and lets `authentik.worker` build successfully. So clang is needed for the AWS-LC FIPS dependency rather than for the Rust code itself.
