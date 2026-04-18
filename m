From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyhon314Packages.cert-chain-resolver: fix build, modernize
Date: Sat, 18 Apr 2026 22:26:46 +0000
Message-ID: <511018.rc3105931448@nixpkgs.nixlore.dev>
In-Reply-To: <511018.patch.15671b3f26e7@nixpkgs.nixlore.dev>
References: <511018@nixpkgs.nixlore.dev> <511018.patch.15671b3f26e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511018#discussion_r3105931448
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cert-chain-resolver/default.nix b/pkgs/development/python-modules/cert-chain-resolver/default.nix
> @@ -32,6 +35,9 @@ buildPythonPackage rec {
>      # Tests require network access
>      "test_cert_returns_completed_chain"
>      "test_display_flag_is_properly_formatted"
> +    "test_find_root[bundle:github.com]"
> +    "test_find_root[bundle:cert-chain-resolver.remcokoopmans.com]"

```suggestion
```

For these two tests, `env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";` might be a better fix.
