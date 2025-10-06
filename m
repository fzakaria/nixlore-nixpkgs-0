From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: make gc mark trace buffer configurable, disable by default
Date: Mon, 06 Oct 2025 13:39:37 +0000
Message-ID: <448201.rc2406383274@nixpkgs.nixlore.dev>
In-Reply-To: <448201.patch.668f710aee92@nixpkgs.nixlore.dev>
References: <448201@nixpkgs.nixlore.dev> <448201.patch.668f710aee92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448201#discussion_r2406383274
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -408,6 +409,7 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.withFeature withNS "ns")
>    ]
>    ++ [
> +    (lib.enableFeature withGcMarkTrace "gc-mark-trace") # increase gc performance for reduced debugability

nit: It may be better to put this comment near `withGcMarkTrace` (line 77)
