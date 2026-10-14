From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/56] fluxer-gifs: init at 2026.1002.153934
Date: Wed, 14 Oct 2026 17:10:39 +0000
Message-ID: <574069.patch.2d6f55f51085@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/2d6f55f51085c176c75e26a27bbbcc4ea7896e1c
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/default.nix |  1 +
 pkgs/servers/web-apps/fluxer/gifs.nix    | 32 ++++++++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/servers/web-apps/fluxer/gifs.nix

diff --git a/pkgs/servers/web-apps/fluxer/default.nix b/pkgs/servers/web-apps/fluxer/default.nix
index 357554410675..d2890718f984 100644
--- a/pkgs/servers/web-apps/fluxer/default.nix
+++ b/pkgs/servers/web-apps/fluxer/default.nix
@@ -4,6 +4,7 @@
   api = callPackage ./api.nix { };
   app-proxy = callPackage ./app-proxy.nix { };
   gateway = callPackage ./gateway.nix { };
+  gifs = callPackage ./gifs.nix { };
   media-proxy = callPackage ./media-proxy.nix { };
   push = callPackage ./push.nix { };
   snowflakes = callPackage ./snowflakes.nix { };
diff --git a/pkgs/servers/web-apps/fluxer/gifs.nix b/pkgs/servers/web-apps/fluxer/gifs.nix
new file mode 100644
index 000000000000..66e8da594c20
--- /dev/null
+++ b/pkgs/servers/web-apps/fluxer/gifs.nix
@@ -0,0 +1,32 @@
+{
+  cacert,
+  fetchFromGitHub,
+  rustPlatform,
+  lib,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "fluxer-gifs";
+  version = "2026.1002.153934";
+
+  src = fetchFromGitHub {
+    owner = "fluxerapp";
+    repo = "fluxer";
+    tag = "${finalAttrs.pname}@${finalAttrs.version}";
+    hash = "sha256-gIV2AU3uWiP3h31awue6h8A+P38rb5ixqoSUefCJr2k=";
+  };
+
+  cargoLock.lockFile = "${finalAttrs.src}/Cargo.lock";
+  buildAndTestSubdir = "fluxer_gifs";
+
+  nativeCheckInputs = [
+    cacert
+  ];
+
+  meta = {
+    description = "Gif search and proxy service for Fluxer, a free and open source instant messaging and VoIP chat app";
+    license = lib.licenses.agpl3Only;
+    homepage = "https://github.com/fluxerapp/fluxer";
+    maintainers = [ lib.maintainers.strangeglyph ];
+    mainProgram = "fluxer-gifs";
+  };
+})
