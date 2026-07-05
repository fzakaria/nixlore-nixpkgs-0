From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiro-cli: fix wayland clipboard access
Date: Sun, 05 Jul 2026 19:18:06 +0000
Message-ID: <538755.rc3525490787@nixpkgs.nixlore.dev>
In-Reply-To: <538755.patch.f6a8fdbda25d@nixpkgs.nixlore.dev>
References: <538755@nixpkgs.nixlore.dev> <538755.patch.f6a8fdbda25d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538755#discussion_r3525490787
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiro-cli/package.nix b/pkgs/by-name/ki/kiro-cli/package.nix
> @@ -45,6 +52,9 @@ stdenv.mkDerivation (finalAttrs: {
>      lib.optionals stdenv.hostPlatform.isLinux [
>        autoPatchelfHook
>      ]
> +    ++ lib.optionals (stdenv.hostPlatform.isLinux && waylandSupport) [
> +      makeWrapper

```suggestion
      makeBinaryWrapper
```

I think this should be preferred.
