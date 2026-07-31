From: "Enjeck C." <patrathewhiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc: document dieHook
Date: Fri, 31 Jul 2026 07:58:13 +0000
Message-ID: <547670.patch.1be7e02fc817@nixpkgs.nixlore.dev>
In-Reply-To: <547670@nixpkgs.nixlore.dev>
References: <547670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547670/commits/1be7e02fc817a5c66b7cf1a8db7646c737d9b3de
X-GitHub-Login: enjeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Describes the die shell function from pkgs/by-name/di/dieHook/die.sh, which prints a message and backtrace and exits 1.
---
 doc/hooks/dieHook.section.md | 23 +++++++++++++++++++++++
 doc/hooks/index.md           |  1 +
 2 files changed, 24 insertions(+)
 create mode 100644 doc/hooks/dieHook.section.md

diff --git a/doc/hooks/dieHook.section.md b/doc/hooks/dieHook.section.md
new file mode 100644
index 000000000000..f9799b8d177d
--- /dev/null
+++ b/doc/hooks/dieHook.section.md
@@ -0,0 +1,23 @@
+# `dieHook` {#diehook}
+
+`dieHook` provides the `die` shell function.
+`die` prints an error message and a backtrace, then exits the build with status 1.
+
+Use this hook when your package runs custom shell code that should fail with a clear error message.
+Add it to `nativeBuildInputs`, the input list for tools used while building the package:
+
+```nix
+{
+  stdenv,
+  dieHook,
+}:
+stdenv.mkDerivation {
+  nativeBuildInputs = [ dieHook ];
+}
+```
+
+Then call it with the message to display:
+
+```bash
+die "something went wrong"
+```
diff --git a/doc/hooks/index.md b/doc/hooks/index.md
index 2307782dec47..6e2dd92989cf 100644
--- a/doc/hooks/index.md
+++ b/doc/hooks/index.md
@@ -16,6 +16,7 @@ cernlib.section.md
 check-phase-thread-limit-hook.section.md
 cmake.section.md
 desktop-file-utils.section.md
+dieHook.section.md
 gdk-pixbuf.section.md
 ghc.section.md
 gnome.section.md
