From: "oliverpool" <git@olivier.pfad.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] hareThirdParty.hare-gi: init at 0.1.0
Date: Sat, 10 Oct 2026 16:02:53 +0000
Message-ID: <572532.patch.0e0453ba11ff@nixpkgs.nixlore.dev>
In-Reply-To: <572532@nixpkgs.nixlore.dev>
References: <572532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572532/commits/0e0453ba11ff42409646e2182785dc7989332b3f
X-GitHub-Login: oliverpool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++
 .../hare-third-party/hare-gi/default.nix      | 76 +++++++++++++++++++
 pkgs/top-level/hare-third-party.nix           |  1 +
 3 files changed, 83 insertions(+)
 create mode 100644 pkgs/development/hare-third-party/hare-gi/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f4f48e5c3d72..6aa40ba3caf2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22023,6 +22023,12 @@
     githubId = 20295134;
     name = "Oliver Ni";
   };
+  oliverpool = {
+    email = "git@olivier.pfad.fr";
+    github = "oliverpool";
+    githubId = 3864879;
+    name = "oliverpool";
+  };
   ollieB = {
     github = "oliverbunting";
     githubId = 1237862;
diff --git a/pkgs/development/hare-third-party/hare-gi/default.nix b/pkgs/development/hare-third-party/hare-gi/default.nix
new file mode 100644
index 000000000000..66fec6ca53e5
--- /dev/null
+++ b/pkgs/development/hare-third-party/hare-gi/default.nix
@@ -0,0 +1,76 @@
+{
+  buildEnv,
+  fetchFromSourcehut,
+  hareHook,
+  lib,
+  stdenv,
+
+  atk,
+  gdk-pixbuf,
+  glib,
+  gobject-introspection,
+  harfbuzz,
+  pango,
+  gtk3,
+  gtk4,
+  graphene,
+}:
+let
+  # .gir files are needed during native build
+  # .h files are needed for tools depending on this package
+  scriptDeps = [
+    # for scripts/generate-gtk{3,4}
+    atk.dev
+    gdk-pixbuf.dev
+    glib.dev
+    gobject-introspection.dev
+    harfbuzz.dev
+    pango.dev
+    # generate-gtk3
+    gtk3.dev
+    # generate-gtk4
+    gtk4.dev
+    graphene.dev
+  ];
+  usrShare = buildEnv {
+    name = "usr-share";
+    paths = scriptDeps;
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hare-gi";
+  version = "0.1.0";
+
+  src = fetchFromSourcehut {
+    owner = "~yerinalexey";
+    repo = "hare-gi";
+    rev = finalAttrs.version;
+    hash = "sha256-L9BatUF+5SJhkFpzvjkDGMk2bSlQCv4ed2W5gJz6P+4=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ hareHook ] ++ scriptDeps;
+  propagatedBuildInputs = scriptDeps;
+
+  postPatch = ''
+    substituteInPlace scripts/generate-gtk3 \
+      --replace-fail "/usr/share/gir-1.0/" "${usrShare}/share/gir-1.0/"
+    substituteInPlace scripts/generate-gtk4 \
+      --replace-fail "/usr/share/gir-1.0/" "${usrShare}/share/gir-1.0/"
+  '';
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  doCheck = true;
+
+  meta = {
+    description = "GObject Introspection code generator for Hare";
+    homepage = "https://sr.ht/~yerinalexey/hare-gi/";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ oliverpool ];
+    inherit (hareHook.meta) platforms badPlatforms;
+    mainProgram = "hare-gi";
+  };
+})
diff --git a/pkgs/top-level/hare-third-party.nix b/pkgs/top-level/hare-third-party.nix
index 6dc7bc50bc69..a66af14f1a6a 100644
--- a/pkgs/top-level/hare-third-party.nix
+++ b/pkgs/top-level/hare-third-party.nix
@@ -8,6 +8,7 @@ lib.makeScope newScope (
   {
     hare-compress = callPackage ../development/hare-third-party/hare-compress { };
     hare-ev = callPackage ../development/hare-third-party/hare-ev { };
+    hare-gi = callPackage ../development/hare-third-party/hare-gi { };
     hare-http = callPackage ../development/hare-third-party/hare-http { };
     hare-json = callPackage ../development/hare-third-party/hare-json { };
     hare-ssh = callPackage ../development/hare-third-party/hare-ssh { };
