From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] greptimedb: add dashboard
Date: Fri, 27 Nov 2026 12:02:18 +0000
Message-ID: <594073.patch.238f58783dc4@nixpkgs.nixlore.dev>
In-Reply-To: <594073@nixpkgs.nixlore.dev>
References: <594073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594073/commits/238f58783dc4178d93e0ced0ad183389a1d0a8c6
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/greptimedb/package.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/by-name/gr/greptimedb/package.nix b/pkgs/by-name/gr/greptimedb/package.nix
index 6e8687d520a0..95cec8a3e121 100644
--- a/pkgs/by-name/gr/greptimedb/package.nix
+++ b/pkgs/by-name/gr/greptimedb/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   fetchCrate,
   fetchFromGitHub,
+  fetchurl,
   aws-lc,
   pkg-config,
   protobuf,
@@ -38,7 +39,24 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-PhaF+ume7uiTKxG4MOC42FUdlEgadRjByYQeq06p5VU=";
   };
 
+  # prebuilt dashboard UI, versioned by src/servers/dashboard/VERSION
+  dashboardVersion = "0.14.6";
+  dashboardAssets = fetchurl {
+    url = "https://github.com/GreptimeTeam/dashboard/releases/download/v${finalAttrs.dashboardVersion}/build.tar.gz";
+    hash = "sha256-UGMCHRVzsL1rFfP9MOf2hRrb3W4bKimVh2z9vMoS07k=";
+  };
+
   postPatch = ''
+    # The servers build script downloads the dashboard bundle it embeds, which the
+    # sandbox forbids. The release tarball unpacks to dashboard/dist/index.html,
+    # which the build script then takes as already present.
+    versionInSource=$(cat src/servers/dashboard/VERSION)
+    if [ "$versionInSource" != "v${finalAttrs.dashboardVersion}" ]; then
+      echo "dashboardAssets ${finalAttrs.dashboardVersion} does not match $versionInSource" >&2
+      exit 1
+    fi
+    tar xzf ${finalAttrs.dashboardAssets} -C src/servers/dashboard
+
     # otel-arrow-rust regenerates its protos from a directory that sits outside the
     # crate, which cargo vendoring drops. Its generated sources are committed, so
     # the codegen is redundant.
@@ -91,6 +109,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoBuildFlags = [
     "--package"
     "cmd"
+    # release builds serve the dashboard UI from /dashboard
+    "--features"
+    "servers/dashboard"
   ];
 
   # the suite starts a real cluster and reaches object stores over the network
