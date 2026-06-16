From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add flint lang packages
Date: Tue, 16 Jun 2026 18:55:26 +0000
Message-ID: <530494.rc3423261237@nixpkgs.nixlore.dev>
In-Reply-To: <530494.patch.70918cd6a9f4@nixpkgs.nixlore.dev>
References: <530494@nixpkgs.nixlore.dev> <530494.patch.70918cd6a9f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530494#discussion_r3423261237
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flintc/package.nix b/pkgs/by-name/fl/flintc/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    url = "https://github.com/flint-lang/flintc/releases/download/v${version}-core/flintc";
> +    sha256 = "9d6ac80c28a03caf9ce46a83601c1313b3b3adedc1e61997f30918470182a1b0";
> +  };
> +
> +  flsSrc = fetchurl {
> +    url = "https://github.com/flint-lang/flintc/releases/download/v${version}-core/fls";
> +    sha256 = "75fcedf31ccacd26733ed5a5ae19b6ab410ce3aa256bcf79ed8678d8362897a4";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "flint-lang";
    repo = "flintc";
    tag = "v${finalAttrs.version}";
    sha256 = "75fcedf31ccacd26733ed5a5ae19b6ab410ce3aa256bcf79ed8678d8362897a4";
  };
```
Nixpkgs has a builtin specifically for making the fetching of Github repos very convenient.  Also, if we're building from source, we don't have to worry about fetching the two different executables.
