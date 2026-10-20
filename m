From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildPythonPackage: move assertions to `meta.problems` to optimise and expand coverage
Date: Tue, 20 Oct 2026 19:11:16 +0000
Message-ID: <576379.rc4329150184@nixpkgs.nixlore.dev>
In-Reply-To: <576379.patch.d11b0ac1c4c2@nixpkgs.nixlore.dev>
References: <576379@nixpkgs.nixlore.dev> <576379.patch.d11b0ac1c4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576379#discussion_r4329150184
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -468,12 +470,80 @@ lib.extendMkDerivation {
> [...]
> +              "buildPythonPackage-internal-enabledTests-empty"
> +            else
> +              null
> +          } =
> +            {
> +              kind = "broken";
> +              message = ''
> +                buildPythonPackage: ${finalAttrs.name}: Unexpected empty list found in enabledTest* attributes:

This slipped through the "switch to just `name`" commit, because it was introduced later:
```suggestion
                ${finalAttrs.name}: Unexpected empty list found in enabledTest* attributes:
```
