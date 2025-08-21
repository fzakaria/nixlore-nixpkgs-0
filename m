From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] versionCheckHook: add versionCheckScript parameter
Date: Thu, 21 Aug 2025 10:47:48 +0000
Message-ID: <434354.c3210019505@nixpkgs.nixlore.dev>
In-Reply-To: <434354@nixpkgs.nixlore.dev>
References: <434354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434354#issuecomment-3210019505
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On GitHub you can enable the "Hide whitespace" option (hidden behind the small gear icon) to make the diff more readable. Also tools like difftastic exist, but those of course require the PR to be checked out locally. I personally don't really see much value in splitting the commit this way, but if it helps reviewing this PR I will do that of course.

Indeed that hide whitespace option makes it easier, thanks for the info :+1:. I will not insist on this detail, although I personally still try to split commits like that when I think it is needed.

> The problem here is that these arguments could not contain any spaces. For example `versionCheckProgramArgsArray = [ "--version" "--foo=some arg with spaces" ]` couldn't be distinguished from `versionCheckProgramArgsArray = [ "--version" "--foo=some" "arg" "with" "spaces" ]`

Are you sure it is impossible? If you could prove it for me, it'd be great. Try to create a separate setup hook that prints each element in the array, just for testing.

> (see [wgpu-py](https://github.com/NixOS/nixpkgs/blob/a111590ebdb2527f2b74ce7df0019cf7ef9792ec/pkgs/development/python-modules/wgpu-py/default.nix#L137) for a concrete example).

That's an extreme example! When I created `versionCheckHook`, I never expected it to be used for such complex cases :). If you ask me, that example should be even more common, and it should be transformed to a generic `pythonVersionCheckHook`, that can be used in many Python packages!

> (which already defaults to the `mainProgram` path)

I couldn't help but mention that this behavior is new to me :) (https://github.com/NixOS/nixpkgs/pull/412768)

> Besides supporting more than one argument, another advantage of `versionCheckScript` is that it would allow for more complex commands, for example if you need to write something to stdin like in [mini-calc](https://github.com/NixOS/nixpkgs/blob/a111590ebdb2527f2b74ce7df0019cf7ef9792ec/pkgs/by-name/mi/mini-calc/package.nix#L32)

Damn what an outstanding example! I failed to reproduce that behavior even in a `breakpointHook` shell. That's so weird - I'd try to discuss this with upstream, if we are so eager to make it use `versionCheckHook`.

> if you need to chain multiple commands to extract the version like in [menulibre](https://github.com/NixOS/nixpkgs/blob/a111590ebdb2527f2b74ce7df0019cf7ef9792ec/pkgs/by-name/me/menulibre/package.nix#L53)

`versionCheckHook` doesn't need to see the version clearly separated from other text. I successfully managed to make `menulibre` use `versionCheckHook`:

```diff
diff --git a/pkgs/by-name/me/menulibre/package.nix b/pkgs/by-name/me/menulibre/package.nix
index 1a5c1d1743c3..6785cad5b6c1 100644
--- a/pkgs/by-name/me/menulibre/package.nix
+++ b/pkgs/by-name/me/menulibre/package.nix
@@ -7,9 +7,7 @@
   intltool,
   gobject-introspection,
   wrapGAppsHook3,
-  nix-update-script,
-  testers,
-  menulibre,
+  versionCheckHook,
   writableTmpDirAsHomeHook,
 }:

(1/2) Discard this hunk from worktree [y,n,q,a,d,j,J,g,/,e,?]? y
@@ -46,13 +44,8 @@ python3Packages.buildPythonApplication rec {
       --replace-fail 'update_desktop_file(desktop_file, script_path)' ""
   '';

-  passthru = {
-    updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
-      package = menulibre;
-      command = "HOME=$TMPDIR menulibre --version | cut -d' ' -f2";
-    };
-  };
+  nativeCheckInputs = [ versionCheckHook ];
+  doCheck = true;

   meta = with lib; {
     description = "Advanced menu editor with an easy-to-use interface";
```

> or [lib25519](https://github.com/NixOS/nixpkgs/blob/a111590ebdb2527f2b74ce7df0019cf7ef9792ec/pkgs/by-name/li/lib25519/package.nix#L64)

Same:

```diff
diff --git i/pkgs/by-name/li/lib25519/package.nix w/pkgs/by-name/li/lib25519/package.nix
index 0cd67b7b9451..68f4de0db233 100644
--- i/pkgs/by-name/li/lib25519/package.nix
+++ w/pkgs/by-name/li/lib25519/package.nix
@@ -3,7 +3,7 @@
   lib,
   python3,
   fetchzip,
-  testers,
+  versionCheckHook,
   valgrind,
   librandombytes,
   libcpucycles,
@@ -51,19 +51,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   # failure: crypto_pow does not handle p=q overlap
   doInstallCheck = !stdenv.hostPlatform.isDarwin;
-  installCheckPhase = ''
-    runHook preInstallCheck
-    $out/bin/lib25519-test
-    runHook postInstallCheck
-  '';
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/lib25519-test";
 
   passthru = {
     updateScript = ./update.sh;
-    tests.version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-      command = "lib25519-test | head -n 2 | grep version";
-      version = "lib25519 version ${finalAttrs.version}";
-    };
   };
 
   meta = {
```

Though here, it is a bit more dirty. Running the `lib25519-test` file both runs the tests themselves, and looks for the version there too.

> Hm, doesn't `mkDerivation` itself already pull in bash? Is there any other application for setup hooks than to use them in other derivations?

Well I'm sorry but I wasn't clear. Technically you are right - Bash is already very abundant and it wouldn't make any difference. I mostly didn't like the way the hook is executing an external script, but let's put this discussion aside for now.

-----

To summarize, you have given a fair amount of edge cases where seemingly `versionCheckHook` doesn't fit. I wish to keep it simple as it is now. The only actually valid example that demonstrates a (currently mysterious) limit of `versionCheckHook` is that of `mini-calc`, and I think it should be investigated, because we might learn something profound for Nixpkgs in general out of it.

Although I don't think it should be needed for any program in the world, I believe that in principal our Nix - Bash interface should support arguments with spaces, and that should solve even the `python -c 'import .. print(..__version__)'` usecase, which I think should be generalized to a separate `pythonVersionCheckHook` either way.
