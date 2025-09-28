From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: fix tests issues
Date: Sun, 28 Sep 2025 08:04:27 +0000
Message-ID: <446589.rc2384937845@nixpkgs.nixlore.dev>
In-Reply-To: <446589.patch.979a95c40a46@nixpkgs.nixlore.dev>
References: <446589@nixpkgs.nixlore.dev> <446589.patch.979a95c40a46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446589#discussion_r2384937845
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sssd/default.nix b/pkgs/os-specific/linux/sssd/default.nix
> @@ -72,8 +72,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  patches = [ ./fix-ldb-modules-path.patch ];
> +
>    postPatch = ''
>      patchShebangs ./sbus_generate.sh.in
> +
> +    substituteInPlace src/confdb/confdb.c \
> +      --replace "@out@" "${placeholder "out"}" \
> +      --replace "@ldb@" "${ldb}"

These should be `--replace-fail`.
