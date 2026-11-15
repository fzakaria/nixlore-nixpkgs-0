From: "gefla" <gefla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] empserver: disable tests on aarch64-linux
Date: Sun, 15 Nov 2026 09:50:38 +0000
Message-ID: <588160.rc4577893871@nixpkgs.nixlore.dev>
In-Reply-To: <588160.rc4575553221@nixpkgs.nixlore.dev>
References: <588160@nixpkgs.nixlore.dev> <588160.rc4575553221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588160#discussion_r4577893871
X-GitHub-Login: gefla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/empserver/package.nix b/pkgs/by-name/em/empserver/package.nix
> @@ -55,7 +55,10 @@ stdenv.mkDerivation (finalAttrs: {
>      ./bootstrap
>    '';
>  
> -  doCheck = true;
> +  # The smoke-test fails on aarch64-linux (journal.log mismatch);
> +  # disable the check phase there until it is fixed upstream.

Had a chat with Markus, he'll include a fix in the upcoming release. Added a link to commit in the comment.
