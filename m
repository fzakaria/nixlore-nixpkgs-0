From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cider-2: add aarch64 support
Date: Mon, 19 Oct 2026 21:46:16 +0000
Message-ID: <576121.rc4319200086@nixpkgs.nixlore.dev>
In-Reply-To: <576121.patch.55f122a37c93@nixpkgs.nixlore.dev>
References: <576121@nixpkgs.nixlore.dev> <576121.patch.55f122a37c93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576121#discussion_r4319200086
X-GitHub-Login: antoineco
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

nit (style): it might be a bit clearer to have the whole attribute set behind the conditional. In my opinion it's fine if the URL is almost the same for both architectures.
The check on `isAarch64` is enough and can stay, since the declared platforms at the bottom of the file protect against installations on unsupported systems:

```nix
  src = fetchurl (
    if stdenv.hostPlatform.isAarch64 then
      {
        url = "https://repo.cider.sh/apt/pool/main/cider-v${finalAttrs.version}-linux-arm64.deb";
        hash = "sha256-HA68YE3z08yFg+1OETondI44ysT/PKjRmntObS+nTe4=";
      }
    else
      {
        url = "https://repo.cider.sh/apt/pool/main/cider-v${finalAttrs.version}-linux-x64.deb";
        hash = "sha256-CanpS0yydWOkGKp/8SIVSJ7EavFUs9xBxUgmL9AUXJU=";
      }
  );
```

A similar pattern can be seen in multiple packages across nixpkgs. Here are 2 randomly chosen examples:
- [p4v](https://github.com/NixOS/nixpkgs/blob/acdfd93d32e2ca537960c653486d497e937ebb17/pkgs/by-name/p4/p4v/package.nix#L11)
- [gdevelop](https://github.com/NixOS/nixpkgs/blob/acdfd93d32e2ca537960c653486d497e937ebb17/pkgs/by-name/gd/gdevelop/linux.nix#L12)
