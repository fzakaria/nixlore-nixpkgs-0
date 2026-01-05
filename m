From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/python: document fixed-point arguments (#271387)
Date: Mon, 05 Jan 2026 15:22:39 +0000
Message-ID: <477149.rc2661871545@nixpkgs.nixlore.dev>
In-Reply-To: <477149.rc2661746766@nixpkgs.nixlore.dev>
References: <477149@nixpkgs.nixlore.dev> <477149.rc2661746766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477149#discussion_r2661871545
X-GitHub-Login: mweinelt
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

It isn't really. We normalize `pname` (e.g. apply lowercasing), but the pypi name may not reflect that, so it is often untied.
