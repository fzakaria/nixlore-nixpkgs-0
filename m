From: "oliverpool" <git@olivier.pfad.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] hareThirdParty.hare-gtk4-layer-shell: init at 0.1.0
Date: Sat, 10 Oct 2026 16:02:55 +0000
Message-ID: <572532.patch.1514a1c4c9db@nixpkgs.nixlore.dev>
In-Reply-To: <572532@nixpkgs.nixlore.dev>
References: <572532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572532/commits/1514a1c4c9db3e7f975c2e3d759eb1a09820979a
X-GitHub-Login: oliverpool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hare-gtk4-layer-shell/default.nix         | 76 +++++++++++++++++++
 pkgs/top-level/hare-third-party.nix           |  1 +
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/development/hare-third-party/hare-gtk4-layer-shell/default.nix

diff --git a/pkgs/development/hare-third-party/hare-gtk4-layer-shell/default.nix b/pkgs/development/hare-third-party/hare-gtk4-layer-shell/default.nix
new file mode 100644
index 000000000000..7beb9b5eab32
--- /dev/null
+++ b/pkgs/development/hare-third-party/hare-gtk4-layer-shell/default.nix
@@ -0,0 +1,76 @@
+{
+  buildEnv,
+  fetchFromSourcehut,
+  hareHook,
+  hareThirdParty,
+  lib,
+  stdenv,
+
+  atk,
+  gdk-pixbuf,
+  glib,
+  gobject-introspection,
+  graphene,
+  gtk4,
+  gtk4-layer-shell,
+  harfbuzz,
+  pango,
+}:
+let
+  # .gir files are needed during native build
+  # .h files are needed for tools depending on this package
+  scriptDeps = [
+    atk.dev
+    gdk-pixbuf.dev
+    glib.dev
+    gobject-introspection.dev
+    graphene.dev
+    graphene.dev
+    gtk4-layer-shell.dev
+    gtk4.dev
+    harfbuzz.dev
+    pango.dev
+  ];
+  usrShare = buildEnv {
+    name = "usr-share";
+    paths = scriptDeps;
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hare-gtk4-layer-shell";
+  version = "0.1.0";
+
+  src = fetchFromSourcehut {
+    owner = "~sircmpwn";
+    repo = "hare-gtk4-layer-shell";
+    rev = finalAttrs.version;
+    hash = "sha256-320TRtkZnaN0IY/RYyCnd+TEr5I+WBN5CWYTGb7covg=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    hareHook
+    hareThirdParty.hare-gi
+  ]
+  ++ scriptDeps;
+  propagatedBuildInputs = scriptDeps;
+
+  postPatch = ''
+    substituteInPlace scripts/generate \
+      --replace-fail "/usr/share/gir-1.0/" "${usrShare}/share/gir-1.0/"
+  '';
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  doCheck = true;
+
+  meta = {
+    description = "gtk4-layer-shell bindings for Hare";
+    homepage = "https://git.sr.ht/~sircmpwn/hare-gtk4-layer-shell";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ oliverpool ];
+    inherit (hareHook.meta) platforms badPlatforms;
+  };
+})
diff --git a/pkgs/top-level/hare-third-party.nix b/pkgs/top-level/hare-third-party.nix
index 7e43adf0ff6b..98ea6e5b3f80 100644
--- a/pkgs/top-level/hare-third-party.nix
+++ b/pkgs/top-level/hare-third-party.nix
@@ -10,6 +10,7 @@ lib.makeScope newScope (
     hare-compress = callPackage ../development/hare-third-party/hare-compress { };
     hare-ev = callPackage ../development/hare-third-party/hare-ev { };
     hare-gi = callPackage ../development/hare-third-party/hare-gi { };
+    hare-gtk4-layer-shell = callPackage ../development/hare-third-party/hare-gtk4-layer-shell { };
     hare-http = callPackage ../development/hare-third-party/hare-http { };
     hare-json = callPackage ../development/hare-third-party/hare-json { };
     hare-ssh = callPackage ../development/hare-third-party/hare-ssh { };
