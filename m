From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: remove reference to clang
Date: Thu, 18 Sep 2025 20:23:11 +0000
Message-ID: <444023.rc2361079673@nixpkgs.nixlore.dev>
In-Reply-To: <444023.rc2360755571@nixpkgs.nixlore.dev>
References: <444023@nixpkgs.nixlore.dev> <444023.rc2360755571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444023#discussion_r2361079673
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
> @@ -154,8 +156,12 @@ llvmPackages_19.stdenv.mkDerivation (finalAttrs: {
>      substituteInPlace $out/etc/clickhouse-server/config.xml \
>        --replace-fail "<errorlog>/var/log/clickhouse-server/clickhouse-server.err.log</errorlog>" "<console>1</console>" \
>        --replace-fail "<level>trace</level>" "<level>warning</level>"
> +    remove-references-to -t ${llvmPackages_19.stdenv.cc} $out/bin/clickhouse

Yeah just bind it
