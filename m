From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime4: drop openssl_1_1
Date: Tue, 16 Jun 2026 08:48:00 +0000
Message-ID: <531298.rc3419328079@nixpkgs.nixlore.dev>
In-Reply-To: <531298.rc3419249921@nixpkgs.nixlore.dev>
References: <531298@nixpkgs.nixlore.dev> <531298.rc3419249921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531298#discussion_r3419328079
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
> @@ -227,5 +228,9 @@ stdenv.mkDerivation (finalAttrs: {
>        "aarch64-linux"
>        "x86_64-linux"
>      ];
> +    problems.removal.message = "We have removed Python 3.3 package support ahead of upstream schedule but if you do not use any old packages, this should just work.";

I think this is fine, the warning is not misleading:
> warning: Package 'sublimetext4-4205' in /home/gep/nixpkgs/pkgs/applications/editors/sublime/4/common.nix:218 has the following problem: removal: We have removed Python 3.3 package support ahead of upstream schedule but if you do not use any old packages, this should just work. See https://nixos.org/manual/nixpkgs/unstable#sec-problems

Currently there's also `meta.problems.maintainerless` that also doesn't warn by default and fits even less for this use case, I wonder if it's worth adding something like `meta.problems.modified` for making modifications that are visible to users from upstream's distribution.
