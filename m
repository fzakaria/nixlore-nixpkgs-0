From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapQtAppsHook: support structuredAttrs
Date: Thu, 04 Jun 2026 00:45:57 +0000
Message-ID: <526277.rc3352758032@nixpkgs.nixlore.dev>
In-Reply-To: <526277.rc3352710120@nixpkgs.nixlore.dev>
References: <526277@nixpkgs.nixlore.dev> <526277.rc3352710120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526277#discussion_r3352758032
X-GitHub-Login: MattSturgeon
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

Thanks for investigating a fix. I opted to just drop the `--chdir` part of the integration test, though.

We're not actually testing `makeBinaryWrapper`'s features; the test only cares that `wrapQtAppsHook` **correctly used** `makeBinaryWrapper` to wrap the exe, with the expected wrapper flags.

Dropping the `--chdir` assertions actually makes the test more focused on what it's supposed to be asserting.
