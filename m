From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lrcget: 2.1.0 -> 2.2.0
Date: Sat, 19 Sep 2026 12:09:37 +0000
Message-ID: <564408.rc4053135552@nixpkgs.nixlore.dev>
In-Reply-To: <564408.patch.b6f6f5d7003e@nixpkgs.nixlore.dev>
References: <564408@nixpkgs.nixlore.dev> <564408.patch.b6f6f5d7003e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564408#discussion_r4053135552
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lr/lrcget/package.nix b/pkgs/by-name/lr/lrcget/package.nix
> @@ -48,9 +57,63 @@ rustPlatform.buildRustPackage rec {
> [...]
> +
> +      dict = language: filename: hash: {
> +        inherit filename language;
> +        source = fetchurl {
> +          url = "https://lindera.dev/${filename}";
> +          inherit hash;
> +        };
> +      };

To improve readability of the function calls below, I think this should accepts its args in an attrset.
i.e.

```suggestion
      dict = {
        language,
        filename,
        hash,
      }: {
        inherit filename language;
        source = fetchurl {
          url = "https://lindera.dev/${filename}";
          inherit hash;
        };
      };
```
