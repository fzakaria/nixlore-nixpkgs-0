From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: fix <pkg>.overridePythonAttrs correctness regarding meta.problems.unsupportedPython
Date: Wed, 14 Oct 2026 19:59:16 +0000
Message-ID: <570621.rc4275606248@nixpkgs.nixlore.dev>
In-Reply-To: <570621.patch.85831189d6c6@nixpkgs.nixlore.dev>
References: <570621@nixpkgs.nixlore.dev> <570621.patch.85831189d6c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570621#discussion_r4275606248
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
> @@ -523,6 +608,112 @@ let
> [...]
> +                  applyOverridingWith newArgsCandidatesId packageStubs
> +                )
> +                // applyOverridingWith newArgsCandidatesId (
> +                  applyOverridingWith newArgsCandidatesDisabled packageStubs
> +                )
> +                // applyOverridingWith newArgsCandidatesDisabled (
> +                  applyOverridingWith newArgsCandidatesDisabled packageStubs
> +                )

Clever way to ensure complete test coverage for different override patterns.
