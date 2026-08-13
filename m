From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bqplot: 0.12.46 -> 0.13.1
Date: Thu, 13 Aug 2026 16:12:33 +0000
Message-ID: <546811.rc3777055567@nixpkgs.nixlore.dev>
In-Reply-To: <546811.rc3777019847@nixpkgs.nixlore.dev>
References: <546811@nixpkgs.nixlore.dev> <546811.rc3777019847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546811#discussion_r3777055567
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bqplot/default.nix b/pkgs/development/python-modules/bqplot/default.nix
> @@ -1,33 +1,89 @@
> [...]
> +
> +    sourceRoot = "${src.name}/js";
> +
> +    # no hashes are missing
> +    missingHashes = writeText "missing-hashes.json" /* json */ ''
> +      {}
> +    '';
> +

without it

```
❯ git diff --no-ext-diff
diff --git a/pkgs/development/python-modules/bqplot/default.nix b/pkgs/development/python-modules/bqplot/default.nix
index 3732fe13b476..431f992a7977 100644
--- a/pkgs/development/python-modules/bqplot/default.nix
+++ b/pkgs/development/python-modules/bqplot/default.nix
@@ -33,11 +33,6 @@ let

     sourceRoot = "${src.name}/js";

-    # no hashes are missing
-    missingHashes = writeText "missing-hashes.json" /* json */ ''
-      {}
-    '';
-
     yarnOfflineCache = yarn-berry_3.fetchYarnBerryDeps {
       inherit src;
       yarnLock = "js/yarn.lock";
❯ nix build -f . python3Packages.bqplot -L --builders ""
bqplot-frontend> Running phase: unpackPhase
bqplot-frontend> unpacking source archive /nix/store/ycbcr8fi0wmrn855xli82sf1s35l5nk3-source
bqplot-frontend> source root is source/js
bqplot-frontend> Running phase: patchPhase
bqplot-frontend> Running phase: updateAutotoolsGnuConfigScriptsPhase
bqplot-frontend> Running phase: configurePhase
bqplot-frontend> no configure script, doing nothing
bqplot-frontend> Executing yarnBerryConfigHook
bqplot-frontend> Validating consistency between /build/source/js/yarn.lock and /nix/store/3z8z3d0ys63wqsrl2cdnqyfrxwsvj5nv-offline/yarn.lock
bqplot-frontend> Validating consistency of missing-hashes.json
bqplot-frontend> You must specify missingHashes in your derivation
error: Cannot build '/nix/store/ykaiq31j1hp8m7bkdf10vajzdbn4n8hd-bqplot-frontend-0.13.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/d60mwx8lsga8xpvsjf8dnjbnqqivyzyp-bqplot-frontend-0.13.1
       Last 11 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/ycbcr8fi0wmrn855xli82sf1s35l5nk3-source
       > source root is source/js
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Executing yarnBerryConfigHook
       > Validating consistency between /build/source/js/yarn.lock and /nix/store/3z8z3d0ys63wqsrl2cdnqyfrxwsvj5nv-offline/yarn.lock
       > Validating consistency of missing-hashes.json
       > You must specify missingHashes in your derivation
       For full logs, run:
         nix log /nix/store/ykaiq31j1hp8m7bkdf10vajzdbn4n8hd-bqplot-frontend-0.13.1.drv
error: Cannot build '/nix/store/v95qim4ygjiaf1f1n9265kjdk7wxjd0q-python3.13-bqplot-0.13.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/l9ksh0ajni9bp2637vk1yfg0cy3iynqc-python3.13-bqplot-0.13.1-dist
         /nix/store/nn38bargnzji3p7bnjzkz7kphlp42vgz-python3.13-bqplot-0.13.1
```
