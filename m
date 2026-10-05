From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] navidrome-unwrapped: init
Date: Mon, 05 Oct 2026 23:21:25 +0000
Message-ID: <570661.patch.c7800aad6d9e@nixpkgs.nixlore.dev>
In-Reply-To: <570661@nixpkgs.nixlore.dev>
References: <570661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570661/commits/c7800aad6d9eb461cea989b29865494ea464f04c
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/na/navidrome-unwrapped/6221.patch |  34 +++++
 .../na/navidrome-unwrapped/package.nix        | 130 ++++++++++++++++++
 pkgs/by-name/na/navidrome/6221.patch          |  34 -----
 3 files changed, 164 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/na/navidrome-unwrapped/6221.patch
 create mode 100644 pkgs/by-name/na/navidrome-unwrapped/package.nix
 delete mode 100644 pkgs/by-name/na/navidrome/6221.patch

diff --git a/pkgs/by-name/na/navidrome-unwrapped/6221.patch b/pkgs/by-name/na/navidrome-unwrapped/6221.patch
new file mode 100644
index 000000000000..f2f78079c40f
--- /dev/null
+++ b/pkgs/by-name/na/navidrome-unwrapped/6221.patch
@@ -0,0 +1,34 @@
+From 6f4b1279e20781f1271cf73a7fe85b74c6258958 Mon Sep 17 00:00:00 2001
+From: Deluan <deluan@navidrome.org>
+Date: Thu, 24 Sep 2026 21:57:45 -0400
+Subject: [PATCH] test(server): make the handleM3U spec independent of spec
+ order
+
+It relied on another spec having set auth.PublicTokenAuth, so it panicked whenever Ginkgo ran it first.
+---
+ server/public/handle_shares_test.go | 3 +++
+ 1 file changed, 3 insertions(+)
+
+diff --git a/server/public/handle_shares_test.go b/server/public/handle_shares_test.go
+index 1bf631fd453..4de2a75c18f 100644
+--- a/server/public/handle_shares_test.go
++++ b/server/public/handle_shares_test.go
+@@ -4,7 +4,9 @@ import (
+ 	"net/http"
+ 	"net/http/httptest"
+ 
++	"github.com/go-chi/jwtauth/v5"
+ 	"github.com/navidrome/navidrome/core"
++	"github.com/navidrome/navidrome/core/auth"
+ 	"github.com/navidrome/navidrome/model"
+ 	"github.com/navidrome/navidrome/tests"
+ 	. "github.com/onsi/ginkgo/v2"
+@@ -17,6 +19,7 @@ var _ = Describe("handleM3U", func() {
+ 	var pub *Router
+ 
+ 	BeforeEach(func() {
++		auth.PublicTokenAuth = jwtauth.New("HS256", []byte("test-secret"), nil)
+ 		ds = &tests.MockDataStore{}
+ 		shareRepo = &tests.MockShareRepo{}
+ 		ds.MockedShare = shareRepo
+
diff --git a/pkgs/by-name/na/navidrome-unwrapped/package.nix b/pkgs/by-name/na/navidrome-unwrapped/package.nix
new file mode 100644
index 000000000000..a4a2df9c1ff5
--- /dev/null
+++ b/pkgs/by-name/na/navidrome-unwrapped/package.nix
@@ -0,0 +1,130 @@
+{
+  buildGo127Module,
+  buildPackages,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  lib,
+  nodejs_24,
+  npmHooks,
+  pkg-config,
+  stdenv,
+  ffmpeg-headless,
+  taglib,
+  zlib,
+  nixosTests,
+  nix-update-script,
+  ffmpegSupport ? true,
+  versionCheckHook,
+  plugins ? [ ],
+}:
+
+buildGo127Module (finalAttrs: {
+  pname = "navidrome";
+  version = "0.64.2";
+
+  src = fetchFromGitHub {
+    owner = "navidrome";
+    repo = "navidrome";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-6667wi23YSPdF/LL5k7VmYEAM5rxQYjqlvAtg5vJzj4=";
+  };
+
+  patches = [
+    ./6221.patch
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  vendorHash = "sha256-/3NhF/OHDxWrciN5GdROiO1yhjjdm5F5ntW7h6tzFGc=";
+
+  npmRoot = "ui";
+
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) src;
+    sourceRoot = "${finalAttrs.src.name}/ui";
+    hash = "sha256-uRF9cf6HZE0gyCvGTEZ520d2gMsxmccEYLJBgc47pMg=";
+  };
+
+  nativeBuildInputs = [
+    nodejs_24
+    npmHooks.npmConfigHook
+    pkg-config
+  ];
+
+  runtimeInputs = plugins;
+
+  overrideModAttrs = oldAttrs: {
+    nativeBuildInputs = lib.filter (drv: drv != npmHooks.npmConfigHook) oldAttrs.nativeBuildInputs;
+    preBuild = null;
+  };
+
+  buildInputs = [
+    taglib
+    zlib
+  ];
+
+  excludedPackages = [
+    "plugins"
+  ];
+
+  ldflags = [
+    "-X"
+    "github.com/navidrome/navidrome/consts.gitSha=${finalAttrs.src.rev}"
+    "-X"
+    "github.com/navidrome/navidrome/consts.gitTag=v${finalAttrs.version}"
+  ];
+
+  env = lib.optionalAttrs stdenv.cc.isGNU {
+    CGO_CFLAGS = toString [ "-Wno-return-local-addr" ];
+  };
+
+  postPatch = ''
+    patchShebangs ui/bin/update-workbox.sh
+  '';
+
+  preBuild = ''
+    make buildjs
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share/plugins/
+    ${lib.concatMapStringsSep "\n" (plugin: ''
+      ln -s ${plugin}/share/${plugin.pname}.ndp $out/share/plugins/
+    '') plugins}
+  '';
+
+  tags = [
+    "netgo"
+    "sqlite_fts5"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  postFixup = lib.optionalString ffmpegSupport ''
+    wrapProgram $out/bin/navidrome \
+      --prefix PATH : ${lib.makeBinPath [ ffmpeg-headless ]}
+  '';
+
+  passthru = {
+    inherit plugins;
+    tests.navidrome = nixosTests.navidrome;
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Music Server and Streamer compatible with Subsonic/Airsonic";
+    mainProgram = "navidrome";
+    homepage = "https://www.navidrome.org/";
+    license = lib.licenses.gpl3Only;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+    maintainers = with lib.maintainers; [
+      aciceri
+      tebriel
+      RossSmyth
+    ];
+    # Broken on Darwin: sandbox-exec: pattern serialization length exceeds maximum (NixOS/nix#4119)
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+})
diff --git a/pkgs/by-name/na/navidrome/6221.patch b/pkgs/by-name/na/navidrome/6221.patch
deleted file mode 100644
index f2f78079c40f..000000000000
--- a/pkgs/by-name/na/navidrome/6221.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-From 6f4b1279e20781f1271cf73a7fe85b74c6258958 Mon Sep 17 00:00:00 2001
-From: Deluan <deluan@navidrome.org>
-Date: Thu, 24 Sep 2026 21:57:45 -0400
-Subject: [PATCH] test(server): make the handleM3U spec independent of spec
- order
-
-It relied on another spec having set auth.PublicTokenAuth, so it panicked whenever Ginkgo ran it first.
----
- server/public/handle_shares_test.go | 3 +++
- 1 file changed, 3 insertions(+)
-
-diff --git a/server/public/handle_shares_test.go b/server/public/handle_shares_test.go
-index 1bf631fd453..4de2a75c18f 100644
---- a/server/public/handle_shares_test.go
-+++ b/server/public/handle_shares_test.go
-@@ -4,7 +4,9 @@ import (
- 	"net/http"
- 	"net/http/httptest"
- 
-+	"github.com/go-chi/jwtauth/v5"
- 	"github.com/navidrome/navidrome/core"
-+	"github.com/navidrome/navidrome/core/auth"
- 	"github.com/navidrome/navidrome/model"
- 	"github.com/navidrome/navidrome/tests"
- 	. "github.com/onsi/ginkgo/v2"
-@@ -17,6 +19,7 @@ var _ = Describe("handleM3U", func() {
- 	var pub *Router
- 
- 	BeforeEach(func() {
-+		auth.PublicTokenAuth = jwtauth.New("HS256", []byte("test-secret"), nil)
- 		ds = &tests.MockDataStore{}
- 		shareRepo = &tests.MockShareRepo{}
- 		ds.MockedShare = shareRepo
-
