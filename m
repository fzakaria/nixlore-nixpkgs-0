From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime4: drop openssl_1_1
Date: Fri, 19 Jun 2026 22:10:32 +0000
Message-ID: <531298.rc3444739083@nixpkgs.nixlore.dev>
In-Reply-To: <531298.rc3442264208@nixpkgs.nixlore.dev>
References: <531298@nixpkgs.nixlore.dev> <531298.rc3442264208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531298#discussion_r3444739083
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

I was aware of the `//` overwriting the prior `problems` and I think it's fine as that warning is not necessary when the user already gets a hard error.
