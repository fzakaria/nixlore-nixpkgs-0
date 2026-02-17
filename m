From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.argostranslate: modernize, update, and enable tests
Date: Tue, 17 Feb 2026 20:46:01 +0000
Message-ID: <491472.rc2819005321@nixpkgs.nixlore.dev>
In-Reply-To: <491472.patch.de5dec98665a@nixpkgs.nixlore.dev>
References: <491472@nixpkgs.nixlore.dev> <491472.patch.de5dec98665a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491472#discussion_r2819005321
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/argostranslate/default.nix b/pkgs/development/python-modules/argostranslate/default.nix
> @@ -59,7 +64,8 @@ buildPythonPackage rec {
>    meta = {
>      description = "Open-source offline translation library written in Python";
>      homepage = "https://www.argosopentech.com";
> +    changelog = "${finalAttrs.src.meta.homepage}/releases/tag/${finalAttrs.src.tag}";

```suggestion
    changelog = "https://www.github.com/argosopentech/argos-translate/releases/tag/${finalAttrs.src.tag}";
```

We usually hardcode the `https://www.github.com/...` as it makes life easier when editing the derivation.
