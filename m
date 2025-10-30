From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.overriding: refactor and allow non-bool expected value
Date: Thu, 30 Oct 2025 18:13:50 +0000
Message-ID: <456848.rc2479064474@nixpkgs.nixlore.dev>
In-Reply-To: <456848.rc2477947491@nixpkgs.nixlore.dev>
References: <456848@nixpkgs.nixlore.dev> <456848.rc2477947491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456848#discussion_r2479064474
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
> @@ -309,14 +309,34 @@ let
> [...]
> -stdenvNoCC.mkDerivation {
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  __structuredAttrs = true;
>    name = "test-overriding";
> -  passthru = { inherit tests; };
> +  passthru = {
> +    inherit tests;
> +    failures = lib.runTests (finalAttrs.passthru.tests // { tests = lib.attrNames tests; });

> isn't it just an alternative to the below, that also attempts to print the `expr` and `expected` results using `toPretty`?

IIUC, the design of `tests.overriding` avoids context from test cases, which would break if we print `expr` and `expected` in `buildCommand`.

`tests.overriding` is essentially a collection of evaluation tests for build helpers. But we need it as a package test, and therefore the package part. The name `failures` comes from a search across Nixpkgs with keyword "lib.runTests", and 3 in 5 result are `failures = lib.runTests {`.

I added it as an alternative to building the package (`nix eval -f . tests.overriding.failures`), which hopefully ease staging change testing. Still, having two test frameworks is kinda redundant, and we could just tell people to look at `tests.overriding.tests`.
