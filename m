From: "gefla" <gefla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] empserver: disable tests on aarch64-linux
Date: Sat, 14 Nov 2026 13:41:16 +0000
Message-ID: <588160.rc4573700439@nixpkgs.nixlore.dev>
In-Reply-To: <588160.rc4573620017@nixpkgs.nixlore.dev>
References: <588160@nixpkgs.nixlore.dev> <588160.rc4573620017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588160#discussion_r4573700439
X-GitHub-Login: gefla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/empserver/package.nix b/pkgs/by-name/em/empserver/package.nix
> @@ -55,7 +55,9 @@ stdenv.mkDerivation (finalAttrs: {
>      ./bootstrap
>    '';
>  
> -  doCheck = true;
> +  # The smoke-test fails on aarch64-linux (journal.log mismatch);
> +  # disable the check phase there until it is fixed upstream.

I've talked to Markus and he's prepared a fix that'll land in the next release, but it isn't pushed yet. I'll update the comment to mention that this can be dropped with the next release after 4.4.1.
