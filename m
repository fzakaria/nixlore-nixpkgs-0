From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphify: 0.4.23 -> 0.9.28
Date: Sun, 02 Aug 2026 10:23:52 +0000
Message-ID: <546600.rc3698688946@nixpkgs.nixlore.dev>
In-Reply-To: <546600@nixpkgs.nixlore.dev>
References: <546600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546600#discussion_r3698688946
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
> @@ -203,6 +203,13 @@ buildPythonPackage {
> [...]
>    pythonImportsCheck = [ snakeCaseName ];
> 
> +  # The derivation is named `python-tree-sitter-<lang>` per the nixpkgs naming
> +  # convention, but the distribution it builds must keep the upstream name
> +  # `tree_sitter_<lang>` so consumers declaring a `tree-sitter-<lang>`
> +  # dependency resolve it. pythonMetadataCheckPhase looks the distribution up
> +  # by `pname`, so it always fails on that intentional mismatch.
> +  dontCheckPythonMetadata = true;

Can the phase be parameterized and then use the correct string for this package set, instead?
