From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/python: document fixed-point arguments (#271387)
Date: Mon, 05 Jan 2026 14:43:59 +0000
Message-ID: <477149.rc2661746766@nixpkgs.nixlore.dev>
In-Reply-To: <477149.patch.f8f04a972e3c@nixpkgs.nixlore.dev>
References: <477149@nixpkgs.nixlore.dev> <477149.patch.f8f04a972e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477149#discussion_r2661746766
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -207,6 +207,40 @@ following are specific to `buildPythonPackage`:
> [...]
> +
> +```nix
> +buildPythonPackage (finalAttrs: {
> +  pname = "pyspread";
> +  version = "2.4";
> +  src = fetchPypi {
> +    pname = "pyspread";
> +    inherit (finalAttrs) version;

I'd expect it to inherit `pname` as well, this is one of the few times I'd think using `pname` would be fine (as opposed to e.g: `fetchFromGitHub`'s `repo` argument).
