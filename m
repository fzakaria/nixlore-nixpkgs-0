From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pam: disable audit when cross-compiling from darwin
Date: Sun, 31 Aug 2025 08:49:25 +0000
Message-ID: <438635.rc2312336930@nixpkgs.nixlore.dev>
In-Reply-To: <438635.rc2311972793@nixpkgs.nixlore.dev>
References: <438635@nixpkgs.nixlore.dev> <438635.rc2311972793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438635#discussion_r2312336930
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-pam/package.nix b/pkgs/by-name/li/linux-pam/package.nix
> @@ -21,7 +21,7 @@
>    docbook_xsl_ns,
>    nix-update-script,
>    withLogind ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
> -  withAudit ? lib.meta.availableOn stdenv.hostPlatform audit,
> +  withAudit ? lib.meta.availableOn stdenv.hostPlatform audit && !stdenv.buildPlatform.isDarwin,

Done. The nix formatter broke it into two lines because the condition was too long, so I added a comment to the more relevant line.
