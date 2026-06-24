From: "thomasjm" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ark: add a Jupyter kernel definition
Date: Wed, 24 Jun 2026 09:55:34 +0000
Message-ID: <534888.patch.cf7043a63819@nixpkgs.nixlore.dev>
In-Reply-To: <534888@nixpkgs.nixlore.dev>
References: <534888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534888/commits/cf7043a63819420a57ea57ad514ab52cd4be3ba8
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jupyter-kernels/r-ark/default.nix | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/applications/editors/jupyter-kernels/r-ark/default.nix

diff --git a/pkgs/applications/editors/jupyter-kernels/r-ark/default.nix b/pkgs/applications/editors/jupyter-kernels/r-ark/default.nix
new file mode 100644
index 000000000000..2c7a6be07046
--- /dev/null
+++ b/pkgs/applications/editors/jupyter-kernels/r-ark/default.nix
@@ -0,0 +1,31 @@
+{ ark }:
+
+# Jupyter notebook:
+# nix shell --impure --expr 'with import ./. {}; [ (jupyter.override { definitions.r = r-ark-kernel.definition; }) ]' -c jupyter-notebook
+
+{
+  definition = {
+    displayName = "Ark R Kernel";
+    argv = [
+      "${ark}/bin/ark"
+      "--connection_file"
+      "{connection_file}"
+      "--session-mode"
+      "notebook"
+    ];
+    language = "R";
+    # Ark logs at INFO to stderr by default, which includes Jupyter messages.
+    # The notebook forwards this to the cell output, so quiet it to warnings.
+    #
+    # The `ark::console::console_comm=error` directive additionally silences a
+    # per-cell "UI comm is absent during dispatch" warning: after every execute,
+    # ark unconditionally tries to push an environment-pane update over the
+    # Positron-only `positron.ui` comm, which a plain Jupyter frontend never
+    # opens.
+    env = {
+      RUST_LOG = "ark=warn,ark::console::console_comm=error";
+    };
+    logo32 = null;
+    logo64 = null;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bff44351dd14..14ada77305ed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2327,6 +2327,7 @@ with pkgs;
     definitions = {
       clojure = clojupyter.definition;
       octave = octave-kernel.definition;
+      r = r-ark-kernel.definition;
       # wolfram = wolfram-for-jupyter-kernel.definition; # unfree
     };
   };
@@ -4557,6 +4558,8 @@ with pkgs;
 
   octave-kernel = recurseIntoAttrs (callPackage ../applications/editors/jupyter-kernels/octave { });
 
+  r-ark-kernel = callPackage ../applications/editors/jupyter-kernels/r-ark { };
+
   octavePackages = recurseIntoAttrs octave.pkgs;
 
   # PHP interpreters, packages and extensions.
