From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/python: document fixed-point arguments (#271387)
Date: Mon, 12 Jan 2026 19:22:23 +0000
Message-ID: <477149.rc2683576291@nixpkgs.nixlore.dev>
In-Reply-To: <477149.rc2661746766@nixpkgs.nixlore.dev>
References: <477149@nixpkgs.nixlore.dev> <477149.rc2661746766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477149#discussion_r2683576291
X-GitHub-Login: MattSturgeon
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

Even if you do reuse the name for `pname` and `src.pname`, it's best to use a locally defined variable rather than `finalAttrs.pname`. Values in `finalAttrs` represent the final state, including any user defined overrides.

`pname` is an example of something an end-user may wish to override, e.g. `pname = prevAttrs.pname + "-with-my-tweaks"`. Such an override shouldn't propagate to the `src`'s project.
