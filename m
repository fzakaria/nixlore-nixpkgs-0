From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] various: fix `meta.changelog` in orphaned packages, batch 3
Date: Fri, 15 May 2026 22:01:40 +0000
Message-ID: <516195.rc3251225697@nixpkgs.nixlore.dev>
In-Reply-To: <516195.patch.534a8f3eb96b@nixpkgs.nixlore.dev>
References: <516195@nixpkgs.nixlore.dev> <516195.patch.534a8f3eb96b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516195#discussion_r3251225697
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/panflute/default.nix b/pkgs/development/python-modules/panflute/default.nix
> @@ -26,7 +26,7 @@ buildPythonPackage rec {
>    meta = {
>      description = "Pythonic alternative to John MacFarlane's pandocfilters, with extra helper functions";
>      homepage = "https://scorreia.com/software/panflute";
> -    changelog = "https://github.com/sergiocorreia/panflute/releases/tag/${version}";
> +    # changelog = "https://github.com/sergiocorreia/panflute/releases/tag/${version}";

Why has this one been commented? https://github.com/sergiocorreia/panflute/releases/tag/v2.3.0 seems acceptable as a changelog?
```suggestion
    changelog = "https://github.com/sergiocorreia/panflute/releases/tag/v${version}";
```
