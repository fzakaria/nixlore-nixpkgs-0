From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/25] tailscale: split passthru Go tests by top-level directory
Date: Wed, 28 Oct 2026 12:56:17 +0000
Message-ID: <580040.patch.e3b665ddd013@nixpkgs.nixlore.dev>
In-Reply-To: <580040@nixpkgs.nixlore.dev>
References: <580040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580040/commits/e3b665ddd013b62fb05ddb1da8a5a41c8643a527
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running every Go test in one derivation made `tailscale.tests.tests`
slow to build and hard to rerun: a single flaky test anywhere meant
rebuilding and rerunning the whole suite, and because buildGoModule's
check phase tests one package at a time and stops at the first failure,
each attempt only surfaced one broken package.

Give each large top-level directory its own `go-<dir>` derivation, plus
`go-other` for everything else so that new upstream directories are
still covered. Each derivation skips building the binaries and runs a
single `go test` over its packages, which reports every failure at once.

The split derivations run the same 301 packages as before.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 056a6ea8981ab05a82e556dd67887385e1b3be1f)
---
 pkgs/by-name/ta/tailscale/package.nix | 83 +++++++++++++++++++++++++--
 1 file changed, 77 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 5813a86844e4..6d226f86479c 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -89,7 +89,7 @@ buildGo127Module (finalAttrs: {
   # panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
   __darwinAllowLocalNetworking = true;
 
-  # Tests are in the `tests` passthru derivation because they are flaky, frequently causing build failures.
+  # Tests are in the `go-*` passthru derivations because they are flaky, frequently causing build failures.
   doCheck = false;
 
   preCheck = ''
@@ -252,11 +252,82 @@ buildGo127Module (finalAttrs: {
       --zsh <($out/bin/tailscale completion zsh)
   '';
 
-  passthru.tests = {
-    inherit (nixosTests) headscale;
-    inherit tailscale-nginx-auth;
-    tests = finalAttrs.finalPackage.overrideAttrs { doCheck = true; };
-  };
+  passthru.tests =
+    let
+      # Top-level directories whose Go tests get a derivation of their own.
+      # Packages in every other directory are tested by `go-other`.
+      goTestGroups = [
+        "client"
+        "cmd"
+        "control"
+        "derp"
+        "drive"
+        "feature"
+        "ipn"
+        "k8s-operator"
+        "kube"
+        "net"
+        "ssh"
+        "tsnet"
+        "tstest"
+        "tsweb"
+        "types"
+        "util"
+        "wgengine"
+      ];
+
+      mkGoTests =
+        name: pattern: excludedDirs:
+        let
+          excludeRegex = "^tailscale\\.com/(${
+            lib.concatMapStringsSep "|" lib.escapeRegex (
+              [ "tool" ] ++ finalAttrs.excludedPackages ++ excludedDirs
+            )
+          })(/|$)";
+        in
+        finalAttrs.finalPackage.overrideAttrs (old: {
+          pname = "${old.pname}-go-tests-${name}";
+          outputs = [ "out" ];
+          dontBuild = true;
+          doCheck = true;
+
+          # A single `go test` invocation for the whole group, so that every
+          # failing package is reported rather than only the first.
+          checkPhase = ''
+            runHook preCheck
+            # We do not set trimpath for tests, in case they reference test assets
+            export GOFLAGS=''${GOFLAGS//-trimpath/}
+
+            tags=${lib.escapeShellArg (lib.concatStringsSep "," finalAttrs.tags)}
+            packages=$(go list -tags="$tags" ${pattern} | { grep -v -E ${lib.escapeShellArg excludeRegex} || true; })
+            if [[ -z $packages ]]; then
+              echo "error: no Go packages matched ${pattern}" >&2
+              exit 1
+            fi
+
+            go test -vet=off -p "$NIX_BUILD_CORES" -tags="$tags" \
+              -ldflags=${lib.escapeShellArg (toString finalAttrs.ldflags)} \
+              $checkFlags $packages
+
+            runHook postCheck
+          '';
+
+          installPhase = ''
+            runHook preInstall
+            touch $out
+            runHook postInstall
+          '';
+          postInstall = "";
+        });
+    in
+    {
+      inherit (nixosTests) headscale;
+      inherit tailscale-nginx-auth;
+      go-other = mkGoTests "other" "./..." goTestGroups;
+    }
+    // lib.genAttrs' goTestGroups (
+      dir: lib.nameValuePair "go-${dir}" (mkGoTests dir "./${dir}/..." [ ])
+    );
 
   meta = {
     homepage = "https://tailscale.com";
