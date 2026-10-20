From: "yannhodiesne" <yannhodiesne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cider-2: add aarch64 support
Date: Tue, 20 Oct 2026 16:53:47 +0000
Message-ID: <576121.rc4327734267@nixpkgs.nixlore.dev>
In-Reply-To: <576121.rc4319200086@nixpkgs.nixlore.dev>
References: <576121@nixpkgs.nixlore.dev> <576121.rc4319200086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576121#discussion_r4327734267
X-GitHub-Login: yannhodiesne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cider-2/package.nix b/pkgs/by-name/ci/cider-2/package.nix
> @@ -21,8 +21,14 @@ stdenv.mkDerivation (finalAttrs: {
>    version = "4.0.17";
>  
>    src = fetchurl {
> -    url = "https://repo.cider.sh/apt/pool/main/cider-v${finalAttrs.version}-linux-x64.deb";
> -    hash = "sha256-CanpS0yydWOkGKp/8SIVSJ7EavFUs9xBxUgmL9AUXJU=";
> +    url = "https://repo.cider.sh/apt/pool/main/cider-v${finalAttrs.version}-linux-${
> +      if stdenv.hostPlatform.isAarch64 then "arm64" else "x64"

way cleaner than my previous attempt, just pushed it, thank you!
