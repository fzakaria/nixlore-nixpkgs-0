From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dirsearch: fix changelog url
Date: Fri, 01 May 2026 16:01:31 +0000
Message-ID: <515003.rc3173958412@nixpkgs.nixlore.dev>
In-Reply-To: <515003.rc3172271215@nixpkgs.nixlore.dev>
References: <515003@nixpkgs.nixlore.dev> <515003.rc3172271215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515003#discussion_r3173958412
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dirsearch/default.nix b/pkgs/development/python-modules/dirsearch/default.nix
> @@ -40,7 +40,7 @@ buildPythonPackage rec {
>    src = fetchFromGitHub {
>      owner = "maurosoria";
>      repo = "dirsearch";
> -    rev = "v${version}";
> +    tag = "v${version}";

no, splitting a 4 character change into 2 commits is ridiculous

I changed rev to tag, because it is in line with the changelog referencing a tag.

Also the nixpkgs manual says `tag` should be preferred over `rev` for fetching a tag.

> If you want to fetch a tag you should pass the tag parameter instead of rev which has the same effect as setting rev = "refs/tags"/${version}". This is safer than just setting rev = version w.r.t. possible branch and tag name conflicts.
