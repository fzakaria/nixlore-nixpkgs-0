From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildPythonPackage: move assertions to `meta.problems` to optimise and expand coverage
Date: Tue, 20 Oct 2026 13:09:30 +0000
Message-ID: <576379.rc4325299968@nixpkgs.nixlore.dev>
In-Reply-To: <576379.patch.d11b0ac1c4c2@nixpkgs.nixlore.dev>
References: <576379@nixpkgs.nixlore.dev> <576379.patch.d11b0ac1c4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576379#discussion_r4325299968
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -433,86 +433,90 @@ lib.extendMkDerivation {
> [...]
> -            if meta ? problems.buildPythonPackage-internal-disabled-overridePythonAttrs then
> -              "buildPythonPackage-internal-disabled-overridePythonAttrs"
> -            else
> -              null
> -          } =
> -            {
> +        problems =
> +          let

This commit has an empty `let/in` - and I would personally not have a commit just for formatting. Not a big deal, though.
