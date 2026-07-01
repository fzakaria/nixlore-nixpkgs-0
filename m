From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: state benefit of fixed point arguments
Date: Wed, 01 Jul 2026 17:38:42 +0000
Message-ID: <537499.rc3507971801@nixpkgs.nixlore.dev>
In-Reply-To: <537499.patch.8a2f69744c6c@nixpkgs.nixlore.dev>
References: <537499@nixpkgs.nixlore.dev> <537499.patch.8a2f69744c6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537499#discussion_r3507971801
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -204,25 +204,9 @@ following are specific to `buildPythonPackage`:
> [...]
>  
> -##### Using fixed-point arguments {#buildpythonpackage-fixed-point-arguments}
> +##### Writing override-compatible packages {#buildpythonpackage-fixed-point-arguments}
>  
> -Both `buildPythonPackage` and `buildPythonApplication` support [fixed-point arguments](#chap-build-helpers-finalAttrs), similar to `stdenv.mkDerivation`.
> -This allows you to reference the final attributes of the derivation.
> -
> -Instead of using `rec`:

I suppose that the reason the existing docs explicitly called out `rec` is that fixpoint-args are a great excuse to move away from `rec` and all of its associated footguns. A ridiculous number of python packages are using `rec` today, so it's helpful to remind people that it's _not_ a best practice.

Not necessarily relevant to people writing _new_ packages, though. So I can get behind simplifying these docs.
