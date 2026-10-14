From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/56] fluxer-media-proxy: init at 2026.1003.2520
Date: Wed, 14 Oct 2026 17:10:34 +0000
Message-ID: <574069.patch.b6749606cf3a@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/b6749606cf3a09f6c67c5da6e5c8bfe29fc059e8
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/default.nix     |  1 +
 pkgs/servers/web-apps/fluxer/media-proxy.nix | 58 ++++++++++++++++++++
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/servers/web-apps/fluxer/media-proxy.nix

diff --git a/pkgs/servers/web-apps/fluxer/default.nix b/pkgs/servers/web-apps/fluxer/default.nix
index c4cad1e69dd9..aaeacecdaede 100644
--- a/pkgs/servers/web-apps/fluxer/default.nix
+++ b/pkgs/servers/web-apps/fluxer/default.nix
@@ -4,4 +4,5 @@
   api = callPackage ./api.nix { };
   app-proxy = callPackage ./app-proxy.nix { };
   gateway = callPackage ./gateway.nix { };
+  media-proxy = callPackage ./media-proxy.nix { };
 }
diff --git a/pkgs/servers/web-apps/fluxer/media-proxy.nix b/pkgs/servers/web-apps/fluxer/media-proxy.nix
new file mode 100644
index 000000000000..bbfc1e5be625
--- /dev/null
+++ b/pkgs/servers/web-apps/fluxer/media-proxy.nix
@@ -0,0 +1,58 @@
+{
+  pkg-config,
+  vips,
+  libheif,
+  ffmpeg,
+  lcms2,
+  libwebp,
+  libyuv,
+  libde265,
+  dav1d,
+  libaom,
+  cacert,
+  fetchFromGitHub,
+  rustPlatform,
+  lib,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "fluxer-media-proxy";
+  version = "2026.1003.2520";
+
+  src = fetchFromGitHub {
+    owner = "fluxerapp";
+    repo = "fluxer";
+    tag = "${finalAttrs.pname}@${finalAttrs.version}";
+    hash = "sha256-NHMB7FoBK1ccg8rt94NwN8FMsHSPQSCH1YPN2p2gnKU=";
+  };
+
+  cargoLock.lockFile = "${finalAttrs.src}/Cargo.lock";
+  buildAndTestSubdir = "fluxer_media_proxy";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  nativeCheckInputs = [
+    cacert
+  ];
+
+  buildInputs = [
+    vips
+    libheif
+    ffmpeg
+    lcms2
+    libwebp
+    libyuv
+    libde265
+    dav1d
+    libaom
+  ];
+
+  meta = {
+    description = "High-throughput media transcoding proxy for Fluxer, a free and open source instant messaging and VoIP chat app";
+    license = lib.licenses.agpl3Only;
+    homepage = "https://github.com/fluxerapp/fluxer";
+    maintainers = [ lib.maintainers.strangeglyph ];
+    mainProgram = "fluxer-media-proxy";
+  };
+})
