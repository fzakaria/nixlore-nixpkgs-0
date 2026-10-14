From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/56] fluxer-push: init at 2026.1001.150158
Date: Wed, 14 Oct 2026 17:10:35 +0000
Message-ID: <574069.patch.3b8d93e1ceb2@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/3b8d93e1ceb2108f6827f789dedfb27ac4856e3b
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/default.nix |  1 +
 pkgs/servers/web-apps/fluxer/push.nix    | 32 ++++++++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/servers/web-apps/fluxer/push.nix

diff --git a/pkgs/servers/web-apps/fluxer/default.nix b/pkgs/servers/web-apps/fluxer/default.nix
index aaeacecdaede..6cfec41696fb 100644
--- a/pkgs/servers/web-apps/fluxer/default.nix
+++ b/pkgs/servers/web-apps/fluxer/default.nix
@@ -5,4 +5,5 @@
   app-proxy = callPackage ./app-proxy.nix { };
   gateway = callPackage ./gateway.nix { };
   media-proxy = callPackage ./media-proxy.nix { };
+  push = callPackage ./push.nix { };
 }
diff --git a/pkgs/servers/web-apps/fluxer/push.nix b/pkgs/servers/web-apps/fluxer/push.nix
new file mode 100644
index 000000000000..a5780fca2422
--- /dev/null
+++ b/pkgs/servers/web-apps/fluxer/push.nix
@@ -0,0 +1,32 @@
+{
+  cacert,
+  fetchFromGitHub,
+  rustPlatform,
+  lib,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "fluxer-push";
+  version = "2026.1001.150158";
+
+  src = fetchFromGitHub {
+    owner = "fluxerapp";
+    repo = "fluxer";
+    tag = "${finalAttrs.pname}@${finalAttrs.version}";
+    hash = "sha256-zs3T9gWmX7RzzpmumZ4OoNFYIKJc16r0yTujC5t8hY4=";
+  };
+
+  cargoLock.lockFile = "${finalAttrs.src}/Cargo.lock";
+  buildAndTestSubdir = "fluxer_push";
+
+  nativeCheckInputs = [
+    cacert
+  ];
+
+  meta = {
+    description = "Push notification delivery service and push relay for Fluxer, a free and open source instant messaging and VoIP chat app";
+    license = lib.licenses.agpl3Only;
+    homepage = "https://github.com/fluxerapp/fluxer";
+    maintainers = [ lib.maintainers.strangeglyph ];
+    mainProgram = "fluxer-push";
+  };
+})
