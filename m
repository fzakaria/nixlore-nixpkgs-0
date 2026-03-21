From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gomuks-web: 0.2602.0 -> 26.0.3
Date: Sat, 21 Mar 2026 12:52:50 +0000
Message-ID: <501934.patch.baae144d3dcc@nixpkgs.nixlore.dev>
In-Reply-To: <501934@nixpkgs.nixlore.dev>
References: <501934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501934/commits/baae144d3dcc04f969dff8a34d18140863d51c81
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gomuks/gomuks/releases/tag/v0.2603.0
---
 pkgs/by-name/go/gomuks-web/package.nix | 178 +++++++++++--------------
 1 file changed, 78 insertions(+), 100 deletions(-)

diff --git a/pkgs/by-name/go/gomuks-web/package.nix b/pkgs/by-name/go/gomuks-web/package.nix
index 3f6938f5cba4..3e53d9c41d46 100644
--- a/pkgs/by-name/go/gomuks-web/package.nix
+++ b/pkgs/by-name/go/gomuks-web/package.nix
@@ -5,108 +5,86 @@
   buildGoModule,
   nodejs,
   npmHooks,
-  unstableGitUpdater,
-  applyPatches,
-  fetchpatch,
   pkg-config,
   libheif,
 }:
 
-buildGoModule (
-  finalAttrs:
-  let
-    rev = "5b3942a75ccf3dcf244d0e7e5f8e02896b86bbda";
-
-  in
-  {
-    pname = "gomuks-web";
-    version = "0.2602.0";
-
-    proxyVendor = true;
-    vendorHash = "sha256-VjcKxZ9hYxmha5KCuJ5ms7eclAOlsNTWZMmpNhmzX8U=";
-
-    src = applyPatches {
-      src = fetchFromGitHub {
-        owner = "gomuks";
-        repo = "gomuks";
-        inherit rev;
-        hash = "sha256-IpxTlirZCXjUHaZbvDew3WWlt0kuKffJQ4BFix2iQjg=";
-      };
-      patches = [
-        # required patch to use libheif instead of goheif which won't build
-        (fetchpatch {
-          url = "https://github.com/gomuks/gomuks/commit/c794a3e9034d76dc1a8c1598f1ff957ecda9e22d.patch";
-          sha256 = "sha256-QyPX2bLuGHqdv/17Pf+N/f1gq/tAbSQKVagN+6S3rJ8=";
-        })
-      ];
-    };
-
-    nativeBuildInputs = [
-      nodejs
-      npmHooks.npmConfigHook
-      pkg-config
-    ];
-
-    buildInputs = [
-      libheif
-    ];
-
-    env = {
-      npmRoot = "web";
-      npmDeps = fetchNpmDeps {
-        src = "${finalAttrs.src}/web";
-        hash = "sha256-ob85fZDC3Qcos53MGvf+c1eGEO/SvfUTdnjA3T/y6/A=";
-      };
-    };
-
-    postPatch = ''
-      substituteInPlace ./web/build-wasm.sh \
-        --replace-fail 'go.mau.fi/gomuks/version.Tag=$(git describe --exact-match --tags 2>/dev/null)' "go.mau.fi/gomuks/version.Tag=v${finalAttrs.version}" \
-        --replace-fail 'go.mau.fi/gomuks/version.Commit=$(git rev-parse HEAD)' "go.mau.fi/gomuks/version.Commit=${rev}"
-    '';
-
-    doCheck = false;
-
-    tags = [
-      "goolm"
-      "libheif"
-    ];
-
-    ldflags = [
-      "-X 'go.mau.fi/gomuks/version.Tag=v${finalAttrs.version}'"
-      "-X 'go.mau.fi/gomuks/version.Commit=${rev}'"
-      "-X \"go.mau.fi/gomuks/version.BuildTime=$(date -Iseconds)\""
-      "-X \"maunium.net/go/mautrix.GoModVersion=$(cat go.mod | grep 'maunium.net/go/mautrix ' | head -n1 | awk '{ print $2 })\""
-    ];
-
-    subPackages = [
-      "cmd/gomuks"
-      "cmd/gomuks-terminal"
-      "cmd/archivemuks"
-    ];
-
-    preBuild = ''
-      CGO_ENABLED=0 go generate ./web
-    '';
-
-    postInstall = ''
-      mv $out/bin/gomuks $out/bin/gomuks-web
-    '';
-
-    passthru.updateScript = {
-      inherit (finalAttrs) frontend;
-      updateScript = unstableGitUpdater {
-        branch = "main";
-      };
-    };
-
-    meta = {
-      mainProgram = "gomuks-web";
-      description = "Matrix client written in Go";
-      homepage = "https://github.com/tulir/gomuks";
-      license = lib.licenses.agpl3Only;
-      maintainers = [ lib.maintainers.zaphyra ];
-      platforms = lib.platforms.unix;
+buildGoModule (finalAttrs: {
+  pname = "gomuks-web";
+  version = "26.03";
+
+  src = fetchFromGitHub {
+    owner = "gomuks";
+    repo = "gomuks";
+    tag = "v0.${lib.replaceStrings [ "." ] [ "" ] finalAttrs.version}.0";
+    hash = "sha256-lWuZ1UkazG31qfZsRUb4eTc34qazCQlI7k+i9H1cdb4=";
+  };
+
+  proxyVendor = true;
+  vendorHash = "sha256-0h0/pNCd6g3aknDdKmVgojXKHzbtvWK/NVNToVJP0fU=";
+
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    libheif
+  ];
+
+  env = {
+    npmRoot = "web";
+    npmDeps = fetchNpmDeps {
+      src = "${finalAttrs.src}/web";
+      hash = "sha256-9kGKUF+t4miz+uXZVifNhLkwYTK8ZAhFfrAfWF8Rxck=";
     };
-  }
-)
+  };
+
+  postPatch = ''
+    substituteInPlace ./web/build-wasm.sh \
+      --replace-fail 'go.mau.fi/gomuks/version.Tag=$(git describe --exact-match --tags 2>/dev/null)' "go.mau.fi/gomuks/version.Tag=${finalAttrs.src.tag}" \
+      --replace-fail 'go.mau.fi/gomuks/version.Commit=$(git rev-parse HEAD)' "go.mau.fi/gomuks/version.Commit=unknown"
+  '';
+
+  doCheck = false;
+
+  tags = [
+    "goolm"
+    "libheif"
+  ];
+
+  ldflags = [
+    "-X 'go.mau.fi/gomuks/version.Tag=${finalAttrs.src.tag}'"
+    "-X 'go.mau.fi/gomuks/version.Commit=unknown'"
+    "-X \"go.mau.fi/gomuks/version.BuildTime=$(date -Iseconds)\""
+    "-X \"maunium.net/go/mautrix.GoModVersion=$(cat go.mod | grep 'maunium.net/go/mautrix ' | head -n1 | awk '{ print $2 })\""
+  ];
+
+  subPackages = [
+    "cmd/gomuks"
+    "cmd/gomuks-terminal"
+    "cmd/archivemuks"
+  ];
+
+  preBuild = ''
+    CGO_ENABLED=0 go generate ./web
+  '';
+
+  postInstall = ''
+    mv $out/bin/gomuks $out/bin/gomuks-web
+  '';
+
+  passthru.updateScript = {
+    inherit (finalAttrs) frontend;
+  };
+
+  meta = {
+    mainProgram = "gomuks-web";
+    description = "Matrix client written in Go";
+    homepage = "https://github.com/tulir/gomuks";
+    license = lib.licenses.agpl3Only;
+    maintainers = [ lib.maintainers.zaphyra ];
+    platforms = lib.platforms.unix;
+  };
+})
