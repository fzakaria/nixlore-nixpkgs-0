From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filen-cli-rs: init at 0.2.7
Date: Mon, 21 Sep 2026 04:52:36 +0000
Message-ID: <545467.rc4059343376@nixpkgs.nixlore.dev>
In-Reply-To: <545467.patch.7e155746daf7@nixpkgs.nixlore.dev>
References: <545467@nixpkgs.nixlore.dev> <545467.patch.7e155746daf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545467#discussion_r4059343376
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filen-cli-rs/package.nix b/pkgs/by-name/fi/filen-cli-rs/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    "x86_64-darwin" = fetchurl {
> +      url = "https://github.com/FilenCloudDienste/filen-cli-releases/releases/download/${version}/filen-cli-${version}-x86_64-apple-darwin";
> +      hash = "sha256-dD2smdtJKK+fmZ8dI7w794tqDE6jiMuRqAr/p2ThdU8=";
> +    };
> +  };
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "filen-cli-rs";

```suggestion
  pname = "filen-cli-rs-bin";
```

I opened a [PR](https://github.com/NixOS/nixpkgs/pull/563557) to build the same upstream from source.
Could you rename this package with a `-bin` suffix, if you think we still need the binary version?
