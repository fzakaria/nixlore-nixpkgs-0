From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uqbar: disable failing tests
Date: Fri, 13 Mar 2026 17:24:30 +0000
Message-ID: <499403.rc2932711571@nixpkgs.nixlore.dev>
In-Reply-To: <499403.patch.74be91be3f04@nixpkgs.nixlore.dev>
References: <499403@nixpkgs.nixlore.dev> <499403.patch.74be91be3f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499403#discussion_r2932711571
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uqbar/default.nix b/pkgs/development/python-modules/uqbar/default.nix
> @@ -57,6 +57,9 @@ buildPythonPackage (finalAttrs: {
>      # assert not ["\x1b[91mWARNING: dot command 'dot' cannot be run (needed for
>      # graphviz output), check the graphviz_dot setting\x1b[39;49;00m"]
>      "test_sphinx_style_latex"
> +    # Fails with line wrapping differences
> +    "SummarizingRootDocumenter"

Nit: `SummarizingRootDocumenter` doesn't seem to fail due to a line wrapping difference, only `test_sphinx_api_2` does. This is the diff printed when the `SummarizingRootDocumenter` test fails:
```diff
@@ -14,6 +14,4 @@
 .. rubric:: :ref:`uqbar.io <uqbar--io>`
    :class: section-header
-<BLANKLINE>
-Tools for IO and file-system manipulation.
 <BLANKLINE>
 .. raw:: html
@@ -56,6 +54,4 @@
    :class: section-header
 <BLANKLINE>
-Tools for string manipulation.
-<BLANKLINE>
 .. raw:: html
 <BLANKLINE>
```
