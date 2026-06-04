From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapQtAppsHook: support structuredAttrs
Date: Thu, 04 Jun 2026 00:29:45 +0000
Message-ID: <526277.rc3352710120@nixpkgs.nixlore.dev>
In-Reply-To: <526277.patch.cd5e77db8022@nixpkgs.nixlore.dev>
References: <526277@nixpkgs.nixlore.dev> <526277.patch.cd5e77db8022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526277#discussion_r3352710120
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/tests/wrap-qt-apps-hook.nix b/pkgs/development/libraries/qt-6/tests/wrap-qt-apps-hook.nix
> @@ -0,0 +1,192 @@
> [...]
> +
> +  # Integration test: assert program is wrapped with the expected environment
> +  runtime =
> +    runCommandLocal "simple-wrapper-runtime"
> +      {
> +        qtWrapperArgs = [
> +          "--chdir"
> +          "/build/foo"

issue (blocking): avoid hard-coding Linux build cwd

This creates `foo` in the current build directory, but the wrapper chdirs to `/build/foo`. That works in Linux sandbox builds, but fails on Darwin where the build directory is under `/nix/var/nix/builds/...`.

I reproduced this with `nix-build -A tests.qt{5,6}.wrapQtAppsHook.runtime -A tests.qt{5,6}.wrapQtAppsHook.runtime-no-structuredAttrs --no-out-link` on Darwin.
