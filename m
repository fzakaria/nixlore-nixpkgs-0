From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectralsuite: init at 2.2.0
Date: Fri, 21 Nov 2025 10:15:56 +0000
Message-ID: <463653.rc2549250041@nixpkgs.nixlore.dev>
In-Reply-To: <463653@nixpkgs.nixlore.dev>
References: <463653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463653#discussion_r2549250041
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/SpectralSuite/package.nix b/pkgs/by-name/sp/SpectralSuite/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +    repo = "JUCE";
> +    tag = "8.0.6";
> +    hash = "sha256-uwZVBrvb5O9LEh00y93UeEu4u4rd+tLRCdQdxsMpXNg=";
> +  };
> +in
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "SpectralSuite";

```suggestion
  pname = "spectralsuite";
```
1. the versionless part is called `pname`. `name` is composed implicitly as `${pname}-${version}` (except for some scopes, like Python libraries and Vim plugins) and isn't supposed to be set explicitly
2. `pname` should be lowercase all the way, and attrpath and filepath should match it: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
