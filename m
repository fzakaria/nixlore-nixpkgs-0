From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.openssl: drop openssl_1_1 support
Date: Tue, 24 Feb 2026 10:37:54 +0000
Message-ID: <493615.rc2845996742@nixpkgs.nixlore.dev>
In-Reply-To: <493615.patch.c3118ee9d52c@nixpkgs.nixlore.dev>
References: <493615@nixpkgs.nixlore.dev> <493615.patch.c3118ee9d52c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493615#discussion_r2845996742
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -850,10 +849,14 @@ in
> [...]
> -  openssl = attrs: {
> +  openssl =
> +    attrs:
>      # https://github.com/ruby/openssl/issues/369
> -    buildInputs = [ (if (lib.versionAtLeast attrs.version "3.0.0") then openssl else openssl_1_1) ];
> -  };
> +    assert lib.assertMsg (lib.versionAtLeast attrs.version "3.0.0")
> +      "OpenSSL 1.1 is EOL and it's Ruby gem was removed.";

```suggestion
      "OpenSSL 1.1 is EOL and its Ruby gem was removed.";
```
or, as an alternative, "the corresponding"
