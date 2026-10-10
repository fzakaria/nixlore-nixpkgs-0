From: "oliverpool" <git@olivier.pfad.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] hareThirdParty.hare-adwaita: init at 0.1.0
Date: Sat, 10 Oct 2026 16:02:54 +0000
Message-ID: <572532.patch.6c5be1b0644e@nixpkgs.nixlore.dev>
In-Reply-To: <572532@nixpkgs.nixlore.dev>
References: <572532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572532/commits/6c5be1b0644e4964cba7bda11c947ba3e5bf5d57
X-GitHub-Login: oliverpool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hare-third-party/hare-adwaita/default.nix | 75 +++++++++++++++++++
 pkgs/top-level/hare-third-party.nix           |  1 +
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/development/hare-third-party/hare-adwaita/default.nix

diff --git a/pkgs/development/hare-third-party/hare-adwaita/default.nix b/pkgs/development/hare-third-party/hare-adwaita/default.nix
new file mode 100644
index 000000000000..de7fe2314205
--- /dev/null
+++ b/pkgs/development/hare-third-party/hare-adwaita/default.nix
@@ -0,0 +1,75 @@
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
+  harfbuzz,
+  libadwaita,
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
+    gtk4.dev
+    harfbuzz.dev
+    libadwaita.dev
+    pango.dev
+  ];
+  usrShare = buildEnv {
+    name = "usr-share";
+    paths = scriptDeps;
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hare-adwaita";
+  version = "0.1.0";
+
+  src = fetchFromSourcehut {
+    owner = "~sircmpwn";
+    repo = "hare-adwaita";
+    rev = finalAttrs.version;
+    hash = "sha256-E3nlBob3PmWNsfne5yA2qLYzWvrNVfDlMYnWBjYBQh4=";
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
+    description = "Hare bindings for libadwaita";
+    homepage = "https://git.sr.ht/~sircmpwn/hare-adwaita/";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ oliverpool ];
+    inherit (hareHook.meta) platforms badPlatforms;
+  };
+})
diff --git a/pkgs/top-level/hare-third-party.nix b/pkgs/top-level/hare-third-party.nix
index a66af14f1a6a..7e43adf0ff6b 100644
--- a/pkgs/top-level/hare-third-party.nix
+++ b/pkgs/top-level/hare-third-party.nix
@@ -6,6 +6,7 @@ lib.makeScope newScope (
     inherit (self) callPackage;
   in
   {
+    hare-adwaita = callPackage ../development/hare-third-party/hare-adwaita { };
     hare-compress = callPackage ../development/hare-third-party/hare-compress { };
     hare-ev = callPackage ../development/hare-third-party/hare-ev { };
     hare-gi = callPackage ../development/hare-third-party/hare-gi { };
