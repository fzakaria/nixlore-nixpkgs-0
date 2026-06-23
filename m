From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime4: drop openssl_1_1
Date: Tue, 23 Jun 2026 16:11:07 +0000
Message-ID: <531298.rc3461205343@nixpkgs.nixlore.dev>
In-Reply-To: <531298.rc3442264208@nixpkgs.nixlore.dev>
References: <531298@nixpkgs.nixlore.dev> <531298.rc3442264208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531298#discussion_r3461205343
X-GitHub-Login: MattSturgeon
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

IIUC, one of the advantages of `meta.problems` is that we could show _multiple_ errors/warnings per package.[^1] A user with a broken `sublime4` package may still wish to be aware that it is marked for removal.

I won't block on it, but I do want to stress that this doesn't seem idiomatic.

I'd personally do something like:
```suggestion
    problems = lib.optionalAttrs config.allowAliases {
      removal.message = "We have removed Python 3.3 package support ahead of upstream schedule but if you do not use any old packages, this should just work.";
    }
    // lib.optionalAttrs (lib.versionOlder buildVersion "4205") {
      broken.message = "Packages, including core ones, do not run without plug-in host depending on insecure OpenSSL.";
    };
```

[^1]: IDK whether we do that today, but even if not we could theoretically in the future.
