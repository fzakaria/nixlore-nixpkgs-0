From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildPythonPackage: move assertions to `meta.problems` to optimise and expand coverage
Date: Mon, 26 Oct 2026 08:55:11 +0000
Message-ID: <576379.rc4375461867@nixpkgs.nixlore.dev>
In-Reply-To: <576379.patch.d11b0ac1c4c2@nixpkgs.nixlore.dev>
References: <576379@nixpkgs.nixlore.dev> <576379.patch.d11b0ac1c4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576379#discussion_r4375461867
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -469,12 +470,81 @@ lib.extendMkDerivation {
> [...]
> +                    if attrs ? pytestFlagsArray && attrs.pytestFlagsArray != null && attrs.pytestFlagsArray != [ ] then
> +                      unsafeGetAttrPos "pytestFlagsArray" attrs
> +                    else
> +                      null;
> +                  posString = optionalString (pos != null) " at ${pos.file}:${toString pos.line}";
> +                in
> +                ''
> +                  ${finalAttrs.name}: Deprecated argument pytestFlagsArray found${posString}

Transient issue with "prefix internal problem messages with finalAttrs.name", (resolved by the final PR diff):

The earlier commit "prefix internal problem messages with finalAttrs.name" misses this _"buildPythonPackage: Deprecated flag pytestFlagsArray"_ case, however the later "mark pytestFlagsArray depreaction with meta.problems" commit resolves it during its refactor.

Also a minor typo: "depreaction" in the commit message should be "deprecation".
