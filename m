From: "Timo Warns" <timow+git@DiningPhilosopher.DE>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plwm: init at 0.5
Date: Tue, 15 Jul 2025 21:48:15 +0000
Message-ID: <425585.patch.33b4f6098aec@nixpkgs.nixlore.dev>
In-Reply-To: <425585@nixpkgs.nixlore.dev>
References: <425585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425585/commits/33b4f6098aec534c7cf54cf56749b5c9bdfe4b8a
X-GitHub-Login: timow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pl/plwm/001-rewrite-paths-for-nix.patch   | 32 ++++++++
 .../002-gcc-pragma-ignore-cast-error.patch    | 21 ++++++
 pkgs/by-name/pl/plwm/package.nix              | 75 +++++++++++++++++++
 3 files changed, 128 insertions(+)
 create mode 100644 pkgs/by-name/pl/plwm/001-rewrite-paths-for-nix.patch
 create mode 100644 pkgs/by-name/pl/plwm/002-gcc-pragma-ignore-cast-error.patch
 create mode 100644 pkgs/by-name/pl/plwm/package.nix

diff --git a/pkgs/by-name/pl/plwm/001-rewrite-paths-for-nix.patch b/pkgs/by-name/pl/plwm/001-rewrite-paths-for-nix.patch
new file mode 100644
index 000000000000..a89dbf0c0c7d
--- /dev/null
+++ b/pkgs/by-name/pl/plwm/001-rewrite-paths-for-nix.patch
@@ -0,0 +1,32 @@
+diff --git a/Makefile b/Makefile
+index f2e5786..74c6655 100644
+--- a/Makefile
++++ b/Makefile
+@@ -4,14 +4,14 @@
+ 
+ CC     ?= cc
+ CSTD    = c99
+-IFLAGS  = -I/usr/lib/swipl/include -I/usr/lib/swi-prolog/include -I/usr/include/freetype2
++IFLAGS  = -I@swi-prolog@/lib/swipl/include
+ WFLAGS  = -Wall -Wextra -Wconversion -Wshadow -pedantic -pedantic-errors
+ OFLAGS  = -O2
+ 
+ CFLAGS  = -std=$(CSTD) $(IFLAGS) $(WFLAGS) $(OFLAGS) -fpic
+ LDFLAGS = -shared -lX11 -lXft -lXrandr
+ 
+-LIB_PATH = /usr/local/lib
++LIB_PATH = @plwm@/lib
+ 
+ BIN_DIR = bin
+ PLWM = $(BIN_DIR)/plwm
+@@ -51,9 +51,7 @@ cppcheck:
+ 
+ clang-tidy:
+ 	clang-tidy --checks='clang-analyzer-*' --extra-arg="-std=$(CSTD)" \
+-	--extra-arg="-I/usr/include/freetype2" \
+-	--extra-arg="-I/usr/lib/swipl/include" \
+-	--extra-arg="-I/usr/lib/swi-prolog/include" \
++	--extra-arg="-I@swi-prolog@/lib/swipl/include" \
+ 	--warnings-as-errors='*' \
+ 	src/plx.c --
+ 
diff --git a/pkgs/by-name/pl/plwm/002-gcc-pragma-ignore-cast-error.patch b/pkgs/by-name/pl/plwm/002-gcc-pragma-ignore-cast-error.patch
new file mode 100644
index 000000000000..8b0f55bb600f
--- /dev/null
+++ b/pkgs/by-name/pl/plwm/002-gcc-pragma-ignore-cast-error.patch
@@ -0,0 +1,21 @@
+diff --git a/src/plx.c b/src/plx.c
+index 05ebc8f..25d9379 100644
+--- a/src/plx.c
++++ b/src/plx.c
+@@ -113,6 +113,8 @@ static int xerrordummy(const Display *dpy, const XErrorEvent *ee); /* copied fro
+
+ static int rr_event_base = -1;
+
++#pragma GCC diagnostic ignored "-Wpedantic" /* ISO C forbids initialization between function pointer and 'void *' */
++#pragma GCC diagnostic push                 /* but pl_function_t is void* which we must use to pass our callbacks */
+ static PL_extension predicates[] = {
+ 	/* functor name               arity C-callback                 flags   remarks */
+ 	{ "x_open_display"            ,  2, x_open_display             , 0 }, /* pass "" for XOpenDisplay(NULL) */
+@@ -181,6 +183,7 @@ static PL_extension predicates[] = {
+ 	{ "c_free"                    ,  1, c_free                     , 0 },
+ 	{ NULL                        ,  0, NULL                       , 0 }
+ };
++#pragma GCC diagnostic pop
+
+ install_t
+ // cppcheck-suppress unusedFunction
diff --git a/pkgs/by-name/pl/plwm/package.nix b/pkgs/by-name/pl/plwm/package.nix
new file mode 100644
index 000000000000..1d72d87cc800
--- /dev/null
+++ b/pkgs/by-name/pl/plwm/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  installShellFiles,
+  libx11,
+  libxft,
+  libxrandr,
+  swi-prolog,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "plwm";
+  version = "0.5";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "Seeker04";
+    repo = "plwm";
+    tag = "v${version}";
+    hash = "sha256-BeqANNV3PZZGsEzy3EMtWLbLzFto/ROhLM0jqPVyDCQ=";
+  };
+
+  patches = [
+    ./001-rewrite-paths-for-nix.patch
+    ./002-gcc-pragma-ignore-cast-error.patch
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    swi-prolog
+  ];
+
+  buildInputs = [
+    libx11
+    libxft
+    libxrandr
+    swi-prolog
+  ];
+
+  preBuild = ''
+    substituteInPlace Makefile \
+      --subst-var-by swi-prolog ${swi-prolog} \
+      --subst-var-by plwm $out
+  '';
+
+  # Don't strip as this would remove the saved state data needed for a
+  # stand-alone prolog executable.
+  # See https://github.com/SWI-Prolog/swipl-devel/issues/1370
+  dontStrip = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    installBin bin/plwm
+    install -Dm555 bin/plx.so -t $out/lib/
+    installManPage docs/plwm.1
+    install -Dm444 config/config.pl -t $out/share/doc/plwm/examples/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/Seeker04/plwm/";
+    changelog = "https://github.com/Seeker04/plwm/blob/${src.rev}/docs/CHANGELOG.md";
+    description = "X11 window manager written in Prolog";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.timow ];
+    inherit (libx11.meta) platforms;
+    badPlatforms = [ lib.systems.inspect.patterns.isDarwin ];
+    mainProgram = "plwm";
+  };
+}
