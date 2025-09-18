From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: remove reference to clang
Date: Thu, 18 Sep 2025 18:56:34 +0000
Message-ID: <444023.rc2360755571@nixpkgs.nixlore.dev>
In-Reply-To: <444023.patch.0e6b8974073c@nixpkgs.nixlore.dev>
References: <444023@nixpkgs.nixlore.dev> <444023.patch.0e6b8974073c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444023#discussion_r2360755571
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
> @@ -154,8 +156,12 @@ llvmPackages_19.stdenv.mkDerivation (finalAttrs: {
>      substituteInPlace $out/etc/clickhouse-server/config.xml \
>        --replace-fail "<errorlog>/var/log/clickhouse-server/clickhouse-server.err.log</errorlog>" "<console>1</console>" \
>        --replace-fail "<level>trace</level>" "<level>warning</level>"
> +    remove-references-to -t ${llvmPackages_19.stdenv.cc} $out/bin/clickhouse

I initially wanted to use `finalAttrs.stdenv.cc` here but `stdenv` doesn't exist there, would a `let`-binding for `llvmStdenv` or similar make sense, so there isn't need to repeat `llvmPackages_19.stdenv` 3 times?
