From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildPythonPackage: move assertions to `meta.problems` to optimise and expand coverage
Date: Mon, 26 Oct 2026 08:50:39 +0000
Message-ID: <576379.rc4375426914@nixpkgs.nixlore.dev>
In-Reply-To: <576379.patch.d11b0ac1c4c2@nixpkgs.nixlore.dev>
References: <576379@nixpkgs.nixlore.dev> <576379.patch.d11b0ac1c4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576379#discussion_r4375426914
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -469,12 +470,81 @@ lib.extendMkDerivation {
> [...]
> +                  [
> +                    "enabledTestMark"
> +                    "enabledTestPath"
> +                    "enabledTests"
> +                  ]
> +              + ''
> +                Defining these attributes as empty lists is ambiguous.
> +                To opt out whitelisting, omit them, or set them to `null` when overriding.

"To opt out whitelisting" doesn't quite make sense. We could say:
- To opt out from whitelisting,
- To opt out of whitelisting,
- To prevent whitelisting,
- To disable whitelisting,
- Instead,
