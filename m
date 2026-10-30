From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.spacy 3.8.16 -> 3.8.19
Date: Fri, 30 Oct 2026 19:35:42 +0000
Message-ID: <581093.rc4427762199@nixpkgs.nixlore.dev>
In-Reply-To: <581093.rc4427716258@nixpkgs.nixlore.dev>
References: <581093@nixpkgs.nixlore.dev> <581093.rc4427716258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581093#discussion_r4427762199
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
> @@ -139,6 +139,15 @@ buildPythonPackage (finalAttrs: {
>    ++ lib.optionals stdenv.hostPlatform.isDarwin [
>      # AssertionError: assert 'V' == 'N'
>      "test_tok2vec_frozen_overfitting"
> +    # AttributeError: Can't get local object 'test_doc_retokenize_merge_extension_attrs_invalid.<locals>.<lambda>'
> +    # (Fails under multithreading in the sandbox)

Then there's no reason to combine the change with the version update.
