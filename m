From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {coq,rocq}Packages.mk{Coq,Rocq}Derivation: move env variables into env for structuredAttrs
Date: Mon, 25 May 2026 14:49:18 +0000
Message-ID: <492142.rc3298769991@nixpkgs.nixlore.dev>
In-Reply-To: <492142.patch.8ad58c00a89c@nixpkgs.nixlore.dev>
References: <492142@nixpkgs.nixlore.dev> <492142.patch.8ad58c00a89c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492142#discussion_r3298769991
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/coq/default.nix b/pkgs/build-support/coq/default.nix
> @@ -99,6 +99,7 @@ let
>        "dropDerivationAttrs"
>        "keepAttrs"
>        "enableParallelBuilding"
> +      "env"

**Off-topic:**

It's unfortunate that `// (removeAttrs args args-to-remove)` is on the RHS of the update, so we need to explicitly "remove" args that'd shadow explicit overrides below. I assume there are other things that we'd _want_ `args` to shadow the "default values" below?

These coq & rcoq builders would benefit from being refactored to use `extendMkDerivation`.
