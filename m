From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosign: 2.5.0 -> 2.5.3
Date: Sun, 20 Jul 2025 14:47:00 +0000
Message-ID: <426513.rc2217849390@nixpkgs.nixlore.dev>
In-Reply-To: <426513.patch.dffa225eb8b1@nixpkgs.nixlore.dev>
References: <426513@nixpkgs.nixlore.dev> <426513.patch.dffa225eb8b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426513#discussion_r2217849390
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosign/package.nix b/pkgs/by-name/co/cosign/package.nix
> @@ -50,14 +50,21 @@ buildGoModule (finalAttrs: {
> [...]
> +        "TestLoadCertsKeylessVerification/default_fulcio"
> +        "TestGetCTLogPubKeys"
> +        "TestGetRekorPubKeys"
> +        "TestVerifyEmbeddedSCT"
> +        "TestValidateAndUnpackCertWithSCT"
> +      ];
> +    in
> +    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];

Thanks. I've been putting off going back in these files and identifying the specific tests to skip.
