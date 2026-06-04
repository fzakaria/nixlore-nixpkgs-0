From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapQtAppsHook: support structuredAttrs
Date: Thu, 04 Jun 2026 00:38:08 +0000
Message-ID: <526277.rc3352736383@nixpkgs.nixlore.dev>
In-Reply-To: <526277.rc3352710120@nixpkgs.nixlore.dev>
References: <526277@nixpkgs.nixlore.dev> <526277.rc3352710120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526277#discussion_r3352736383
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

Verified variant locally on Darwin. These attrs pass for both Qt 5 and Qt 6 after using output path instead of `/build`:

```console
nix-build -A tests.qt6.wrapQtAppsHook.simple -A tests.qt6.wrapQtAppsHook.simple-no-structuredAttrs -A tests.qt6.wrapQtAppsHook.runtime -A tests.qt6.wrapQtAppsHook.runtime-no-structuredAttrs --no-out-link
nix-build -A tests.qt5.wrapQtAppsHook.simple -A tests.qt5.wrapQtAppsHook.simple-no-structuredAttrs -A tests.qt5.wrapQtAppsHook.runtime -A tests.qt5.wrapQtAppsHook.runtime-no-structuredAttrs --no-out-link
```

Full tested patch shape:

```diff
diff --git a/pkgs/development/libraries/qt-6/tests/wrap-qt-apps-hook.nix b/pkgs/development/libraries/qt-6/tests/wrap-qt-apps-hook.nix
@@
-          if (strcmp(cwd, "/build/foo") != 0) {
+          const char *expected_cwd = getenv("EXPECTED_CWD");
+          if (!expected_cwd) {
+              fprintf(stderr, "EXPECTED_CWD not set\n");
+              return 1;
+          }
+
+          if (strcmp(cwd, expected_cwd) != 0) {
               fprintf(stderr,
-                      "expected cwd=/build/foo, got=%s\n",
+                      "expected cwd=%s, got=%s\n",
+                      expected_cwd,
                       cwd);
               return 1;
           }
@@
         qtWrapperArgs = [
           "--chdir"
-          "/build/foo"
+          "${placeholder "out"}/foo"
+          "--set"
+          "EXPECTED_CWD"
+          "${placeholder "out"}/foo"
           "--set"
           "WRAPPER_TEST"
           "expected"
@@
-        mkdir foo
+        mkdir "$out/foo"
         "$out/bin/test"
```

This still keeps the cwd behavior covered through `qtWrapperArgs`, while avoiding Linux-only `/build`.
