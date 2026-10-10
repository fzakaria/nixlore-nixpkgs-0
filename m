From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roc: alpha4 -> nightly-2026-11-09-9e85de7
Date: Sat, 10 Oct 2026 22:20:00 +0000
Message-ID: <564994.rc4239406752@nixpkgs.nixlore.dev>
In-Reply-To: <564994.patch.16023b7c0ee1@nixpkgs.nixlore.dev>
References: <564994@nixpkgs.nixlore.dev> <564994.patch.16023b7c0ee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564994#discussion_r4239406752
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roc/package.nix b/pkgs/by-name/ro/roc/package.nix
> @@ -1,111 +1,183 @@
> [...]
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    # The sysroot path baked in at build time points into this source tree, and
> +    # a build tree that still has it would hide a missing install. Move it away
> +    # so the Mach-O links below can only use the copy installed next to the
> +    # binary.
> +    ${lib.optionalString stdenv.hostPlatform.isDarwin ''mv src/cli/darwin "$TMPDIR/build-tree-darwin"''}

this little hack is *fine*, but not great. mainly, the reason this makes me a little skeptical is that we're testing in a build environment that's different from users who would actually use the `roc`. i think instead, we could get a cleaner separation here by using `passthru.tests`. i would probably drop all of the installcheck-related machinery (`doInstallCheck`, `nativeInstallCheckInputs`, `installCheckPhase`), and instead something like
```nix
passthru.tests =
  let
    testScript =
      name: script:
      runCommand name {
        nativeBuildInputs = [
          finalAttrs.finalPackage
          writableTmpDirAsHomeHook
        ];
      } script;
  in
  {
    version = testers.testVersion {
      package = finalAttrs.finalPackage;
      command = "roc version";
      version = nightlyTag;
    };

    # Compile and run a program against roc's bundled default platform.
    # Ensures the embedded LLD can properly link programs.
    helloTest = testScript "roc-hello-world" ''
      cat > main.roc <<'ROC'
      main! = |_args| {
        echo!("Hello from Roc!")
        Ok({})
      }
      ROC

      helloTestOutput=$(roc main.roc)
      if [ "$helloTestOutput" != "Hello from Roc!" ]; then
        echo "helloTest test printed: $helloTestOutput" >&2
        exit 1
      fi
      touch $out
    '';

    # Tests a standalone build, independent of the compiler, along with
    # optimized LLVM codegen.
    aotTest = testScript "roc-aot" ''
      cat > main.roc <<'ROC'
      main! = |_args| {
        echo!("Hello from Roc!")
        Ok({})
      }
      ROC

      roc build --opt=speed main.roc
      aotOutput=$(./main)
      if [ "$aotOutput" != "Hello from Roc!" ]; then
        echo "aotTest test printed: $aotOutput" >&2
        exit 1
      fi
      touch $out
    '';
  };
};
```
what do you think? i don't think this shape is perfect, but i do think there is something to be said for keeping a separation between the build and test environment here. do you think this makes sense, or would you prefer to keep it as is? (also, if you do want to go with this approach, feel free to tweak the exact way it is done; i just went with a straighforward one that came to mind first.
