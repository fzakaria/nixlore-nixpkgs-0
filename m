From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/25] tailscale: allow per-group overrides for split Go tests
Date: Wed, 28 Oct 2026 12:56:23 +0000
Message-ID: <580040.patch.3be055daa431@nixpkgs.nixlore.dev>
In-Reply-To: <580040@nixpkgs.nixlore.dev>
References: <580040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580040/commits/3be055daa4315f31e8ff43d52eefd1b4f763613b
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Map each Go test group to attributes to override in its derivation, and
let a group nest inside another one, so that a test needing special
setup can get it without affecting the rest of its directory.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 0555fce220b436662890116cf4a6d12809bf6cf8)
---
 pkgs/by-name/ta/tailscale/package.nix | 132 ++++++++++++++------------
 1 file changed, 72 insertions(+), 60 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index f654dbd875a3..94139c3326f3 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -203,78 +203,90 @@ buildGo127Module (finalAttrs: {
 
   passthru.tests =
     let
-      # Top-level directories whose Go tests get a derivation of their own.
-      # Packages in every other directory are tested by `go-other`.
-      goTestGroups = [
-        "client"
-        "cmd"
-        "control"
-        "derp"
-        "drive"
-        "feature"
-        "ipn"
-        "k8s-operator"
-        "kube"
-        "net"
-        "ssh"
-        "tsnet"
-        "tstest"
-        "tsweb"
-        "types"
-        "util"
-        "wgengine"
-      ];
+      # Directories whose Go tests get a derivation of their own, mapped to
+      # attributes (or a function of the previous attributes) to override in
+      # it. A directory nested in another group is tested only by its own
+      # group. Packages in every other directory are tested by `go-other`.
+      goTestGroups = {
+        client = { };
+        cmd = { };
+        control = { };
+        derp = { };
+        drive = { };
+        feature = { };
+        ipn = { };
+        k8s-operator = { };
+        kube = { };
+        net = { };
+        ssh = { };
+        tsnet = { };
+        tstest = { };
+        tsweb = { };
+        types = { };
+        util = { };
+        wgengine = { };
+      };
+      goTestDirs = lib.attrNames goTestGroups;
 
       mkGoTests =
-        name: pattern: excludedDirs:
+        name: pattern: excludedDirs: overrides:
         let
           excludeRegex = "^tailscale\\.com/(${
             lib.concatMapStringsSep "|" lib.escapeRegex ([ "tool" ] ++ excludedDirs)
           })(/|$)";
         in
-        finalAttrs.finalPackage.overrideAttrs (old: {
-          pname = "${old.pname}-go-tests-${name}";
-          outputs = [ "out" ];
-          dontBuild = true;
-          doCheck = true;
-
-          # A single `go test` invocation for the whole group, so that every
-          # failing package is reported rather than only the first.
-          checkPhase = ''
-            runHook preCheck
-            # We do not set trimpath for tests, in case they reference test assets
-            export GOFLAGS=''${GOFLAGS//-trimpath/}
-
-            tags=${lib.escapeShellArg (lib.concatStringsSep "," finalAttrs.tags)}
-            packages=$(go list -tags="$tags" ${pattern} | { grep -v -E ${lib.escapeShellArg excludeRegex} || true; })
-            if [[ -z $packages ]]; then
-              echo "error: no Go packages matched ${pattern}" >&2
-              exit 1
-            fi
-
-            go test -vet=off -p "$NIX_BUILD_CORES" -tags="$tags" \
-              -ldflags=${lib.escapeShellArg (toString finalAttrs.ldflags)} \
-              $checkFlags $packages
-
-            runHook postCheck
-          '';
-
-          installPhase = ''
-            runHook preInstall
-            touch $out
-            runHook postInstall
-          '';
-          postInstall = "";
-        });
+        finalAttrs.finalPackage.overrideAttrs (
+          old:
+          {
+            pname = "${old.pname}-go-tests-${name}";
+            outputs = [ "out" ];
+            dontBuild = true;
+            doCheck = true;
+
+            # A single `go test` invocation for the whole group, so that every
+            # failing package is reported rather than only the first.
+            checkPhase = ''
+              runHook preCheck
+              # We do not set trimpath for tests, in case they reference test assets
+              export GOFLAGS=''${GOFLAGS//-trimpath/}
+
+              tags=${lib.escapeShellArg (lib.concatStringsSep "," finalAttrs.tags)}
+              packages=$(go list -tags="$tags" ${pattern} | { grep -v -E ${lib.escapeShellArg excludeRegex} || true; })
+              if [[ -z $packages ]]; then
+                echo "error: no Go packages matched ${pattern}" >&2
+                exit 1
+              fi
+
+              go test -vet=off -p "$NIX_BUILD_CORES" -tags="$tags" \
+                -ldflags=${lib.escapeShellArg (toString finalAttrs.ldflags)} \
+                $checkFlags $packages
+
+              runHook postCheck
+            '';
+
+            installPhase = ''
+              runHook preInstall
+              touch $out
+              runHook postInstall
+            '';
+            postInstall = "";
+          }
+          // lib.toFunction overrides old
+        );
     in
     {
       inherit (nixosTests) headscale;
       inherit tailscale-nginx-auth;
-      go-other = mkGoTests "other" "./..." goTestGroups;
+      go-other = mkGoTests "other" "./..." goTestDirs { };
     }
-    // lib.genAttrs' goTestGroups (
-      dir: lib.nameValuePair "go-${dir}" (mkGoTests dir "./${dir}/..." [ ])
-    );
+    // lib.mapAttrs' (
+      dir: overrides:
+      let
+        name = lib.replaceStrings [ "/" ] [ "-" ] dir;
+        nestedDirs = lib.filter (lib.hasPrefix "${dir}/") goTestDirs;
+      in
+      lib.nameValuePair "go-${name}" (mkGoTests name "./${dir}/..." nestedDirs overrides)
+    ) goTestGroups;
 
   meta = {
     homepage = "https://tailscale.com";
