From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/56] fluxer-messages: init at 2026.1001.150214
Date: Wed, 14 Oct 2026 17:10:40 +0000
Message-ID: <574069.patch.63e9e3552c69@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/63e9e3552c69da95f234810fc446a9e7039a74a1
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/default.nix  |  1 +
 pkgs/servers/web-apps/fluxer/messages.nix | 37 +++++++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/servers/web-apps/fluxer/messages.nix

diff --git a/pkgs/servers/web-apps/fluxer/default.nix b/pkgs/servers/web-apps/fluxer/default.nix
index d2890718f984..410b24759a99 100644
--- a/pkgs/servers/web-apps/fluxer/default.nix
+++ b/pkgs/servers/web-apps/fluxer/default.nix
@@ -6,6 +6,7 @@
   gateway = callPackage ./gateway.nix { };
   gifs = callPackage ./gifs.nix { };
   media-proxy = callPackage ./media-proxy.nix { };
+  messages = callPackage ./messages.nix { };
   push = callPackage ./push.nix { };
   snowflakes = callPackage ./snowflakes.nix { };
   static = callPackage ./static.nix { };
diff --git a/pkgs/servers/web-apps/fluxer/messages.nix b/pkgs/servers/web-apps/fluxer/messages.nix
new file mode 100644
index 000000000000..59f86da4bdf9
--- /dev/null
+++ b/pkgs/servers/web-apps/fluxer/messages.nix
@@ -0,0 +1,37 @@
+{
+  cacert,
+  fetchFromGitHub,
+  rustPlatform,
+  lib,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "fluxer-messages";
+  version = "2026.1001.150214";
+
+  src = fetchFromGitHub {
+    owner = "fluxerapp";
+    repo = "fluxer";
+    tag = "${finalAttrs.pname}@${finalAttrs.version}";
+    hash = "sha256-zs3T9gWmX7RzzpmumZ4OoNFYIKJc16r0yTujC5t8hY4=";
+  };
+
+  cargoLock.lockFile = "${finalAttrs.src}/Cargo.lock";
+  cargoBuildFlags = [
+    "--features"
+    "scylla"
+  ];
+  buildAndTestSubdir = "fluxer_messages";
+  checkType = "debug"; # because of fluxer_svc/src/transport.rs:533:20
+
+  nativeCheckInputs = [
+    cacert
+  ];
+
+  meta = {
+    description = "Message storage service for Fluxer, a free and open source instant messaging and VoIP chat app";
+    license = lib.licenses.agpl3Only;
+    homepage = "https://github.com/fluxerapp/fluxer";
+    maintainers = [ lib.maintainers.strangeglyph ];
+    mainProgram = "fluxer-messages";
+  };
+})
