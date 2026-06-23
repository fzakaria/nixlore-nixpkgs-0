From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime4: drop openssl_1_1
Date: Tue, 23 Jun 2026 23:37:08 +0000
Message-ID: <531298.rc3463585223@nixpkgs.nixlore.dev>
In-Reply-To: <531298.rc3442264208@nixpkgs.nixlore.dev>
References: <531298@nixpkgs.nixlore.dev> <531298.rc3442264208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531298#discussion_r3463585223
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
> @@ -227,5 +229,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      ];
> +    # FIXME: gated behind allowAliases to workaround https://github.com/NixOS/nixpkgs/issues/523712
> +    problems = lib.optionalAttrs config.allowAliases {
> +      removal.message = "We have removed Python 3.3 package support ahead of upstream schedule but if you do not use any old packages, this should just work.";
> +    };
> +  }
> +  // lib.optionalAttrs (lib.versionOlder buildVersion "4205") {
> +    problems.broken.message = "Packages, including core ones, do not run without plug-in host depending on insecure OpenSSL.";

> A user with a broken sublime4 package may still wish to be aware that it is marked for removal.

The warning is made to inform the user that the python 3.3 support *is* removed (or in other words we have made modifications that differ from upstream's distribution) and not that the package or the python 3.3 support is *marked* for removal.
From the tests and the initial implementation I've seen that `meta.problems.removal` is for the latter, something like `meta.problems.modified` would be more appropriate for this case (see https://github.com/NixOS/nixpkgs/pull/531298#discussion_r3419328079). Do you think it's worth adding something like that?

> I'd personally do something like:

Sure, I don't mind the warning next to the hard error, but still feels somewhat unnecessary to me.
