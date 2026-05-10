From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plover: add passthru.withPlugins
Date: Sun, 10 May 2026 19:56:07 +0000
Message-ID: <518828.patch.2534dc8d69ae@nixpkgs.nixlore.dev>
In-Reply-To: <518828@nixpkgs.nixlore.dev>
References: <518828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518828/commits/2534dc8d69aebfa4df5d22c5a47a72e9b281c0f5
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plover/package.nix      | 31 ++++++++++++++++++++++++-
 pkgs/by-name/pl/plover/with-plugins.nix |  4 ++++
 2 files changed, 34 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/pl/plover/with-plugins.nix

diff --git a/pkgs/by-name/pl/plover/package.nix b/pkgs/by-name/pl/plover/package.nix
index 8daff71626ed..da5df018a3e0 100644
--- a/pkgs/by-name/pl/plover/package.nix
+++ b/pkgs/by-name/pl/plover/package.nix
@@ -1,11 +1,40 @@
 {
   lib,
   config,
+  # For wrapper
+  callPackage,
   python3Packages,
   # For aliases
   plover_4,
 }:
-python3Packages.toPythonApplication python3Packages.plover
+
+(python3Packages.toPythonApplication python3Packages.plover).overrideAttrs (
+  finalAttrs: previousAttrs: {
+    passthru = previousAttrs.passthru or { } // {
+      /**
+        Shorthand of
+        ```nix
+        python3.plover.wrapPloverExes python3.withPlugins (ps: [ ps.plover ] ++ selectPackages ps)
+        ```
+        ::: {.note}
+        The result package is unrelated to the main package,
+        and is not affected by overriding applying to the main package.
+        Its `<pkg>.override` interface consists of only the `python3` argument,
+        whose `packageOverrides` can be overridden.
+        :::
+      */
+      withPlugins = callPackage ./with-plugins.nix { };
+      tests = {
+        plover-with-lapwing = finalAttrs.passthru.withPlugins (
+          ps: with ps; [
+            plover-lapwing-aio
+          ]
+        );
+      }
+      // previousAttrs.passthru.tests or { };
+    };
+  }
+)
 # Aliases to now-dropped plover.stable and plover.dev
 # Added 2026-04-22
 # TODO(@ShamrockLee): remove after Nixpkgs 25.11 EOL
diff --git a/pkgs/by-name/pl/plover/with-plugins.nix b/pkgs/by-name/pl/plover/with-plugins.nix
new file mode 100644
index 000000000000..143cd1f675f1
--- /dev/null
+++ b/pkgs/by-name/pl/plover/with-plugins.nix
@@ -0,0 +1,4 @@
+{ python3 }:
+
+selectPackages:
+python3.pkgs.plover.wrapPloverExes (python3.withPackages (ps: [ ps.plover ] ++ selectPackages ps))
