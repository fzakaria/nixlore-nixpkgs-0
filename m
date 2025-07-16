From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/34] autoreconfHook: move to by-name
Date: Wed, 16 Jul 2025 20:24:25 +0000
Message-ID: <425903.patch.198ed3f0fe23@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/198ed3f0fe2384960f1b73720247d9167ec26e1e
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/autoreconf.sh | 15 ---------------
 pkgs/by-name/au/autoreconfHook/hook.sh       | 15 +++++++++++++++
 pkgs/by-name/au/autoreconfHook/package.nix   | 16 ++++++++++++++++
 pkgs/top-level/all-packages.nix              | 19 -------------------
 4 files changed, 31 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/build-support/setup-hooks/autoreconf.sh
 create mode 100644 pkgs/by-name/au/autoreconfHook/hook.sh
 create mode 100644 pkgs/by-name/au/autoreconfHook/package.nix

diff --git a/pkgs/build-support/setup-hooks/autoreconf.sh b/pkgs/build-support/setup-hooks/autoreconf.sh
deleted file mode 100644
index 3d12a17b78c1..000000000000
--- a/pkgs/build-support/setup-hooks/autoreconf.sh
+++ /dev/null
@@ -1,15 +0,0 @@
-appendToVar preConfigurePhases autoreconfPhase
-
-autoreconfPhase() {
-    runHook preAutoreconf
-
-    local flagsArray=()
-    if [[ -v autoreconfFlags ]]; then
-        concatTo flagsArray autoreconfFlags
-    else
-        flagsArray+=(--install --force --verbose)
-    fi
-
-    autoreconf "${flagsArray[@]}"
-    runHook postAutoreconf
-}
diff --git a/pkgs/by-name/au/autoreconfHook/hook.sh b/pkgs/by-name/au/autoreconfHook/hook.sh
new file mode 100644
index 000000000000..3d12a17b78c1
--- /dev/null
+++ b/pkgs/by-name/au/autoreconfHook/hook.sh
@@ -0,0 +1,15 @@
+appendToVar preConfigurePhases autoreconfPhase
+
+autoreconfPhase() {
+    runHook preAutoreconf
+
+    local flagsArray=()
+    if [[ -v autoreconfFlags ]]; then
+        concatTo flagsArray autoreconfFlags
+    else
+        flagsArray+=(--install --force --verbose)
+    fi
+
+    autoreconf "${flagsArray[@]}"
+    runHook postAutoreconf
+}
diff --git a/pkgs/by-name/au/autoreconfHook/package.nix b/pkgs/by-name/au/autoreconfHook/package.nix
new file mode 100644
index 000000000000..869a2ee3b0e9
--- /dev/null
+++ b/pkgs/by-name/au/autoreconfHook/package.nix
@@ -0,0 +1,16 @@
+{
+  makeSetupHook,
+  autoconf,
+  automake,
+  gettext,
+  libtool,
+}:
+makeSetupHook {
+  name = "autoreconf-hook";
+  propagatedBuildInputs = [
+    autoconf
+    automake
+    gettext
+    libtool
+  ];
+} ./hook.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a026195a8b7e..fbd115cfa5f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -204,25 +204,6 @@ with pkgs;
 
   aider-chat-full = aider-chat.withOptional { withAll = true; };
 
-  autoreconfHook = callPackage (
-    {
-      makeSetupHook,
-      autoconf,
-      automake,
-      gettext,
-      libtool,
-    }:
-    makeSetupHook {
-      name = "autoreconf-hook";
-      propagatedBuildInputs = [
-        autoconf
-        automake
-        gettext
-        libtool
-      ];
-    } ../build-support/setup-hooks/autoreconf.sh
-  ) { };
-
   autoreconfHook264 = autoreconfHook.override {
     autoconf = autoconf264;
     automake = automake111x;
