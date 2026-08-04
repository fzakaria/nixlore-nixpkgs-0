From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphify: 0.4.23 -> 0.9.28
Date: Tue, 04 Aug 2026 04:04:14 +0000
Message-ID: <546600.rc3709363299@nixpkgs.nixlore.dev>
In-Reply-To: <546600.rc3698688946@nixpkgs.nixlore.dev>
References: <546600@nixpkgs.nixlore.dev> <546600.rc3698688946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546600#discussion_r3709363299
X-GitHub-Login: brianmcgillion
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

 It was proposed as pythonMetadataCheckName in #546295 and closed by dotlambda — the position is that pname should match the distribution name rather than the check being parameterized (see also the wording in #546373). For this set that's #546689, which is already approved. Dropping my commit in favour of it so this bump will need it in staging before merging.
