From: "Angelo Delefortrie" <angelo.delefortrie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filestash: init at 0-unstable-2025-12-05
Date: Fri, 05 Dec 2025 17:25:32 +0000
Message-ID: <468176.patch.898eb62a0612@nixpkgs.nixlore.dev>
In-Reply-To: <468176@nixpkgs.nixlore.dev>
References: <468176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468176/commits/898eb62a0612a22f490bddf1ff0da79932257034
X-GitHub-Login: angelodlfrtr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filestash/package.nix | 91 +++++++++++++++++++++++++++
 pkgs/by-name/fi/filestash/pwd.patch   | 15 +++++
 2 files changed, 106 insertions(+)
 create mode 100644 pkgs/by-name/fi/filestash/package.nix
 create mode 100644 pkgs/by-name/fi/filestash/pwd.patch

diff --git a/pkgs/by-name/fi/filestash/package.nix b/pkgs/by-name/fi/filestash/package.nix
new file mode 100644
index 000000000000..7a45acde7ec5
--- /dev/null
+++ b/pkgs/by-name/fi/filestash/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  pkg-config,
+  brotli,
+  libraw,
+  giflib,
+  libwebp,
+  libjpeg,
+  libpng,
+  vips,
+}:
+let
+  rev = "8935c628dabeabdeda2dd9d102e01102cceb24bf";
+  buildDate = "20251205";
+  goModuleName = "github.com/mickael-kerjean/filestash";
+in
+buildGoModule {
+  pname = "filestash";
+  version = "0-unstable-2025-12-05";
+
+  src = fetchFromGitHub {
+    inherit rev;
+
+    owner = "mickael-kerjean";
+    repo = "filestash";
+    hash = "sha256-XRzNUbIS9/rcpq5q/b7DthClTDQtf4fA5dkzaJjjTs0=";
+  };
+
+  vendorHash = "sha256-AfgTt4dSUQ8YN+ekHRwmoGJSSMF9SQqS9K7kheQeNNA=";
+
+  excludedPackages = [
+    "server/generator"
+    "server/plugin/plg_override_actiondelete" # Go source code error
+    "server/plugin/plg_override_download" # Go source code error
+  ];
+
+  ldflags = [
+    "-s -w -X ${goModuleName}/server/common.BUILD_REF=${rev} -X ${goModuleName}/server/common.BUILD_DATE=${buildDate}"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    brotli.dev
+    libraw.dev
+    giflib
+    libwebp
+    libjpeg.dev
+    libpng.dev
+    vips.dev
+  ];
+
+  patches = [ ./pwd.patch ];
+
+  postPatch = ''
+    # Don't use static libs.
+    for f in $(find . -type f -name '*.go'); do
+      substituteInPlace "$f" --replace-quiet "-l:libwebp.a" "-lwebp"
+      substituteInPlace "$f" --replace-quiet "-l:libjpeg.a" "-ljpeg"
+      substituteInPlace "$f" --replace-quiet "-l:libpng.a" "-lpng"
+      substituteInPlace "$f" --replace-quiet "-l:libraw.a" "-lraw"
+      substituteInPlace "$f" --replace-quiet "-l:libz.a" "-lz"
+    done
+
+    # Constants set via ldflags.
+    substituteInPlace server/common/constants.go --replace-fail "//go:generate go run ../generator/constants.go" ""
+  '';
+
+  doCheck = true;
+
+  preBuild = ''
+    go generate -x ./server/...
+  '';
+
+  postInstall = ''
+    mv $out/bin/cmd $out/bin/filestash
+  '';
+
+  meta = {
+    mainProgram = "filestash";
+    description = "Web app for managing and sharing files across different storage backends";
+    homepage = "https://github.com/mickael-kerjean/filestash";
+    license = lib.licenses.agpl3Only;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ angelodlfrtr ];
+  };
+}
diff --git a/pkgs/by-name/fi/filestash/pwd.patch b/pkgs/by-name/fi/filestash/pwd.patch
new file mode 100644
index 000000000000..3bcb2bf61f64
--- /dev/null
+++ b/pkgs/by-name/fi/filestash/pwd.patch
@@ -0,0 +1,15 @@
+diff --git a/server/common/files.go b/server/common/files.go
+index 3e580118..a71bf2c2 100644
+--- a/server/common/files.go
++++ b/server/common/files.go
+@@ -15,8 +15,8 @@ func GetCurrentDir() string {
+ 	if MOCK_CURRENT_DIR != "" {
+ 		return MOCK_CURRENT_DIR
+ 	}
+-	ex, _ := os.Executable()
+-	return filepath.Dir(ex)
++	pwd, _ := os.Getwd()
++	return pwd
+ }
+ 
+ func GetAbsolutePath(base string, opts ...string) string {
