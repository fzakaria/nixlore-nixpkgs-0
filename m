From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindery: init at 1.17.0
Date: Tue, 09 Jun 2026 05:25:59 +0000
Message-ID: <529669.rc3378120421@nixpkgs.nixlore.dev>
In-Reply-To: <529669.rc3376534874@nixpkgs.nixlore.dev>
References: <529669@nixpkgs.nixlore.dev> <529669.rc3376534874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529669#discussion_r3378120421
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bindery/package.nix b/pkgs/by-name/bi/bindery/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  subPackages = "cmd/bindery";
> +
> +  npmDeps = fetchNpmDeps {
> +    src = "${finalAttrs.src}/web";
> +    hash = "sha256-EHgKGEbiZ6Yousddczmsn9cAhBM8tLq2VgmqAL5y15M=";
> +  };
> +
> +  npmRoot = "web";

Removing this line causes the following error

```
❯ nix-build -A pkgs.bindery
this derivation will be built:
  /nix/store/cdjfgnlbyyxj3hq7nhd1c7riyd0ms9yl-bindery-1.17.0.drv
building '/nix/store/cdjfgnlbyyxj3hq7nhd1c7riyd0ms9yl-bindery-1.17.0.drv'...
structuredAttrs is enabled
Running phase: unpackPhase
unpacking source archive /nix/store/0j8pdgfz7x2xfigaisdf0lpid7b23js2-source
source root is source
Running phase: patchPhase
Executing npmConfigHook
Configuring npm
Validating consistency between /build/source/package-lock.json and /nix/store/f780xp1hrc7izalvxqc9nsifrxgqm3g0-npm-deps/package-lock.json
/nix/store/ww555mznia5v7sz2w85lblg4amvhkhv1-diffutils-3.12/bin/diff: /build/source/package-lock.json: No such file or directory

ERROR: Missing package-lock.json from src. Expected to find it at: /build/source/package-lock.json
Hint: You can copy a vendored package-lock.json file via postPatch.

error: Cannot build '/nix/store/cdjfgnlbyyxj3hq7nhd1c7riyd0ms9yl-bindery-1.17.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/x6lp8wc3k5w9z6yyf7y6iimh6407q8ba-bindery-1.17.0
       Last 13 log lines:
       > structuredAttrs is enabled
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/0j8pdgfz7x2xfigaisdf0lpid7b23js2-source
       > source root is source
       > Running phase: patchPhase
       > Executing npmConfigHook
       > Configuring npm
       > Validating consistency between /build/source/package-lock.json and /nix/store/f780xp1hrc7izalvxqc9nsifrxgqm3g0-npm-deps/package-lock.json
       > /nix/store/ww555mznia5v7sz2w85lblg4amvhkhv1-diffutils-3.12/bin/diff: /build/source/package-lock.json: No such file or directory
       >
       > ERROR: Missing package-lock.json from src. Expected to find it at: /build/source/package-lock.json
       > Hint: You can copy a vendored package-lock.json file via postPatch.
       >
       For full logs, run:
         nix log /nix/store/cdjfgnlbyyxj3hq7nhd1c7riyd0ms9yl-bindery-1.17.0.drv
```

I also changed `$npmRoot` in preBuild to `web`
