From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.croniter: 6.0.0 -> 6.2.4
Date: Tue, 09 Jun 2026 19:17:35 +0000
Message-ID: <529086.rc3383223015@nixpkgs.nixlore.dev>
In-Reply-To: <529086.rc3382190553@nixpkgs.nixlore.dev>
References: <529086@nixpkgs.nixlore.dev> <529086.rc3382190553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529086#discussion_r3383223015
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/croniter/default.nix b/pkgs/development/python-modules/croniter/default.nix
> @@ -1,43 +1,73 @@
> [...]
> -    python-dateutil
> -    pytz
> +  build-system = [
> +    hatchling
> +    packaging
> +    pathspec
> +    pluggy
> +    trove-classifiers

pathspec and pluggy could be removed however removing packaging and trove-classifiers caused the following

```
error: Cannot build '/nix/store/1ip20njall7zvpssa39ch8i2bipc5s4p-python3.13-croniter-6.2.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/8bsxdjp7k05cgg41jlzs2adwl9gdgn5r-python3.13-croniter-6.2.2
         /nix/store/psvmlyfiwqg7zgshy0lvamkz28vssb3g-python3.13-croniter-6.2.2-dist
       Last 25 log lines:
       > Using pypaInstallPhase
       > Sourcing python-imports-check-hook.sh
       > Using pythonImportsCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing pytest-check-hook
       > Using pytestCheckPhase
       > Using versionCheckHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/s5sxh12ijlh6n1awfr65v20v1p334hz9-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/uv.lock"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       >
       > ERROR Missing dependencies:
       >    trove-classifiers==2026.1.14.14
       >         packaging==26.0
```
