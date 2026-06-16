From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add flint lang packages
Date: Tue, 16 Jun 2026 18:43:32 +0000
Message-ID: <530494.rc3423181762@nixpkgs.nixlore.dev>
In-Reply-To: <530494.patch.6e1ee9d8e21e@nixpkgs.nixlore.dev>
References: <530494@nixpkgs.nixlore.dev> <530494.patch.6e1ee9d8e21e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530494#discussion_r3423181762
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fip-c/package.nix b/pkgs/by-name/fi/fip-c/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "fip-c";
> +  version = "0.3.2";
> +
> +  fipCSrc = fetchurl {
> +    url = "https://github.com/flint-lang/fip/releases/download/v${version}/fip-c";
> +    sha256 = "587441dcba543e44ed01c3435f8b7c7f6b5e07e438a73ceab0a331e140f67faa";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "flint-lang";
    repo = "fip";
    tag = "v${finalAttrs.version}";
    sha256 = "587441dcba543e44ed01c3435f8b7c7f6b5e07e438a73ceab0a331e140f67faa";
  };
```
