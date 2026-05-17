From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] writeTextFile: use `installPhase` and `installCheckPhase`, customisable via `derivationArgs`
Date: Sun, 17 May 2026 16:44:34 +0000
Message-ID: <514080.rc3255051125@nixpkgs.nixlore.dev>
In-Reply-To: <514080.rc3254654482@nixpkgs.nixlore.dev>
References: <514080@nixpkgs.nixlore.dev> <514080.rc3254654482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514080#discussion_r3255051125
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -206,7 +208,15 @@ rec {
> [...]
>            // derivationArgs.meta or { };
> -        passthru = passthru // derivationArgs.passthru or { };
> +        passthru = {
> +          # Configure the checkPhase copatibility layer.
> +          __getDeprecatedCheckPhase-constructorName = "writeTextFile";
> +          __getDeprecatedCheckPhase-handles = { };
> +          # Facilitate derived build helpers' access to the deprecated checkPhase
> +          __getDeprecatedCheckphase = getDeprecatedPhase "checkPhase" "installCheckPhase";

How about
```suggestion
          # Enable us to test the error-throwing behaviour (and the corresponding mitigations) before turning it on globally.
          # TODO(@ShamrockLee): Remove after throwing is turned on globally.
          __getDeprecatedCheckPhase-forceThrow = False;
          # Facilitate derived build helpers' access to the deprecated checkPhase
          # TODO(@ShamrockLee) Remove after `checkPhase` is fully deprecated and no longer handled.
          __getDeprecatedCheckphase = getDeprecatedPhase "checkPhase" "installCheckPhase";
```

The changes include:
- Dropping the `-constructorName` and always use `"writeTextFile"`.
- Providing `-forceThrow` (taking a boolean) instead of `-handles` (taking an attrset), dropping the "force-not-throw functionality.
   In subsequent PRs, we could adopt a tester (similar to the `tests.eval` proposed in PR #477760) to handle future warnings.
