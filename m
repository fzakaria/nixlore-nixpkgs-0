From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] part-db: migrate to buildComposerProject2
Date: Sun, 07 Sep 2025 21:59:03 +0000
Message-ID: <440385.c3264095115@nixpkgs.nixlore.dev>
In-Reply-To: <440385@nixpkgs.nixlore.dev>
References: <440385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440385#issuecomment-3264095115
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I build it locally and seems to be fine
> ## `nixpkgs-review` result
>
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
>
> Command: `nixpkgs-review pr 440385` Commit: `f28ce36bfb258ae3a565bbcadf4a98592e56b00b`
> ### `x86_64-linux`
> ✅ 1 package built:

interesting, I just started the github actions pipeline again to see if it builds now. Maybe it's flaky or the gh actions are broken :thinking:

Last error from previous run was:
```
error: Cannot build '/nix/store/dysakmsvr6glvizhb8zzanj00p860hil-part-db-composer-vendor-1.14.5.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/q92qgalqr621s8dk9d8f0p6xdhlnd3dg-part-db-composer-vendor-1.14.5
       Last 25 log lines:
       >   - Installing webmozart/assert (1.11.0): Extracting archive
       >   - Installing phpdocumentor/reflection-docblock (5.6.0): Extracting archive
       >   - Installing web-auth/webauthn-symfony-bundle (4.9.1): Extracting archive
       > Generating optimized autoload files
       > composer/package-versions-deprecated: Generating version class...
       > composer/package-versions-deprecated: ...done generating version class
       >
       > Run composer recipes at any time to see the status of your Symfony recipes.
       >
       > Finished composerVendorBuildHook
       > Running phase: checkPhase
       > Executing composerVendorCheckHook
       >
       > ERROR: composer files validation failed
       >
       > The validation of the composer.json failed.
       > Make sure that the file composer.json is valid.
       >
       > To address the issue efficiently, follow one of these steps:
       >   1. File an issue in the project's issue tracker with detailed information, and apply any available remote patches as a temporary solution (with fetchpatch).
       >   2. If an immediate fix is needed or if reporting upstream isn't suitable, develop a temporary local patch.
       >
       >
       > This check is blocking, set the attribute composerStrictValidation to false to make it not blocking.
       >
```
