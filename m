From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agent-of-empires: init at 1.4.5
Date: Fri, 22 May 2026 12:23:12 +0000
Message-ID: <498713.c4518603116@nixpkgs.nixlore.dev>
In-Reply-To: <498713@nixpkgs.nixlore.dev>
References: <498713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498713#issuecomment-4518603116
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking out AoE, thanks for PR-ing it...

Couple of things to help:
1. 1.7.1 is available `nix-shell maintainers/scripts/update.nix --argstr package agent-of-empires` to update your repo
2. I believe it's protocol (or at least it was when I was added) to create two commits, the first `maintainers: add gdw2` with just adding yourself as a maintainer, then `agent-of-empires: init at 1.7.1`
3. when I had a go with `nix-build -A agent-of-empires` at 1.7.1, 4 tests failed because 4 tests were breaking it...  An AI generated patch is provided below.   With the patch applied aoe 1.7.1 works for me.

EDIT: Updated patch `.withWeb`
```diff
diff --git a/pkgs/by-name/ag/agent-of-empires/package.nix b/pkgs/by-name/ag/agent-of-empires/package.nix
index 0f103a860..720b51cd6 100644
--- a/pkgs/by-name/ag/agent-of-empires/package.nix
+++ b/pkgs/by-name/ag/agent-of-empires/package.nix
@@ -5,39 +5,84 @@
   pkg-config,
   installShellFiles,
   buildNpmPackage,
+  cacert,
   libgit2,
   openssl,
   zlib,
   stdenv,
   gitMinimal,
+  which,
   nix-update-script,
 }:

 let
-  version = "1.4.5";
+  version = "1.7.1";

   src = fetchFromGitHub {
     owner = "njbrake";
     repo = "agent-of-empires";
     tag = "v${version}";
-    hash = "sha256-4jy3ooWASCQ44q4OenBWXs4gA0MAU+uD2BmaV4k9JO4=";
+    hash = "sha256-9QebjPS2lyrkRd91Dlnj224Pb1rECht94mxB8ERpObc=";
   };

   # Common Rust build arguments shared between the TUI-only and web-enabled variants.
   commonArgs = {
     inherit version src;
-    cargoHash = "sha256-Ic0QncAIcWPMpfYAfEx3x8m41pZcbWyQJJ/2dVu/WMQ=";
+    cargoHash = "sha256-TyM+37Mc7ZiMJZUr9ipHj2n5fEHDRqIOrt/RU+yx8ws=";
     nativeBuildInputs = [
       pkg-config
       installShellFiles
     ];
-    nativeCheckInputs = [ gitMinimal ];
+    nativeCheckInputs = [
+      gitMinimal
+      # Agent availability checks invoke `which`; the e2e harness provides the
+      # agent stub itself.
+      which
+    ];
+    # Some upstream tests mutate $SHELL process-wide while hook tests spawn
+    # commands through $SHELL, so parallel lib tests can race and try to exec a
+    # nonexistent shell such as /usr/bin/fish in the Nix sandbox. Keep the full
+    # suite parallel, but rerun only the race-sensitive hook tests serially.
+    checkFlags = [
+      "--skip=session::repo_config::tests::best_effort_hook_attached_for_cli"
+      "--skip=session::repo_config::tests::best_effort_hook_detaches_when_requested"
+      "--skip=session::repo_config::tests::captured_hook_does_not_force_git_env"
+      "--skip=session::repo_config::tests::streamed_hook_detached_from_tty"
+    ];
+    postCheck = ''
+      hookTestFlags=("-j" "$NIX_BUILD_CORES")
+
+      if [ "''${cargoCheckType}" != "debug" ]; then
+        hookTestFlags+=("--profile" "''${cargoCheckType}")
+      fi
+
+      if [ -n "''${cargoCheckNoDefaultFeatures-}" ]; then
+        hookTestFlags+=("--no-default-features")
+      fi
+
+      if [ -n "''${cargoCheckFeatures-}" ]; then
+        hookTestFlags+=("--features=$(concatStringsSep "," cargoCheckFeatures)")
+      fi
+
+      hookTestFlags+=(
+        "--target" "${stdenv.targetPlatform.rust.rustcTargetSpec}"
+        "--offline"
+        "--lib"
+        "hook"
+        "--"
+        "--test-threads=1"
+      )
+
+      echoCmd 'serial hook test flags' "''${hookTestFlags[@]}"
+      RUST_TEST_THREADS=1 cargo test "''${hookTestFlags[@]}"
+    '';
     buildInputs = [
       libgit2
       openssl
       zlib
     ];
     env.OPENSSL_NO_VENDOR = 1;
+    env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
     postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
       installShellCompletion --cmd aoe \
         --bash <($out/bin/aoe completion bash) \
@@ -54,7 +99,7 @@ let
     pname = "agent-of-empires-web";
     inherit version src;
     sourceRoot = "${src.name}/web";
-    npmDepsHash = "sha256-xk+Tob7yptWVaorn86xVgVtTYz2h0moPJDMe1kXt1Bs=";
+    npmDepsHash = "sha256-AOMyqs0Z67PXVmyWAIWVpLsQ9ORzpkh5vmT2+l8ZcJk=";
     installPhase = ''
       mkdir $out
       cp -r dist $out/
@@ -78,7 +123,9 @@ rustPlatform.buildRustPackage (
     __structuredAttrs = true;

     passthru = {
-      updateScript = nix-update-script { };
+      updateScript = nix-update-script {
+        extraArgs = [ "--subpackage=withWeb" ];
+      };
       # Build variant with the web dashboard included (--features serve).
       # Use as: pkgs.agent-of-empires.withWeb
       withWeb = rustPlatform.buildRustPackage (
```
