From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] top-level/all-packages: remove overwriting by-name callPackage
Date: Fri, 24 Oct 2025 22:27:14 +0000
Message-ID: <453948.rc2462151724@nixpkgs.nixlore.dev>
In-Reply-To: <453948.rc2445859028@nixpkgs.nixlore.dev>
References: <453948@nixpkgs.nixlore.dev> <453948.rc2445859028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453948#discussion_r2462151724
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-web/package.nix b/pkgs/by-name/el/element-web/package.nix
> @@ -3,7 +3,8 @@
>    stdenv,
>    jq,
>    element-web-unwrapped,
> -  conf ? { },
> +  config,
> +  conf ? config.element-web.conf or { },

Scrubbing most ad-hoc `config.` from `pkgs` is on my giant notebook of "changes-to-make".
