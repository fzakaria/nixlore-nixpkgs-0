From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] various: fix `meta.changelog` in orphaned packages, batch 3
Date: Sat, 16 May 2026 03:05:46 +0000
Message-ID: <516195.rc3251905389@nixpkgs.nixlore.dev>
In-Reply-To: <516195.rc3251225697@nixpkgs.nixlore.dev>
References: <516195@nixpkgs.nixlore.dev> <516195.rc3251225697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516195#discussion_r3251905389
X-GitHub-Login: acid-bong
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

see the commit message: their tags and actual releases got out of sync ("2.3.0" is basically doubled, with the prefixed version actually meaning 2.3.1 (as of the metadata)). and GH provides no way to access the release by its title instead of the associated tag

the current version in Nixpkgs is 2.3.1 btw
