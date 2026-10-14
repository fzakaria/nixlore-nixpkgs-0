From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/56] fluxer-snowflakes: init at 2026.1001.150225
Date: Wed, 14 Oct 2026 17:10:37 +0000
Message-ID: <574069.patch.54579792a4e1@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/54579792a4e1dae156e6b3ab29d540e8a8eb6bd1
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/default.nix    |  1 +
 pkgs/servers/web-apps/fluxer/snowflakes.nix | 32 +++++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/servers/web-apps/fluxer/snowflakes.nix

diff --git a/pkgs/servers/web-apps/fluxer/default.nix b/pkgs/servers/web-apps/fluxer/default.nix
index d781c7a4cb67..f825d77ada4f 100644
--- a/pkgs/servers/web-apps/fluxer/default.nix
+++ b/pkgs/servers/web-apps/fluxer/default.nix
@@ -6,5 +6,6 @@
   gateway = callPackage ./gateway.nix { };
   media-proxy = callPackage ./media-proxy.nix { };
   push = callPackage ./push.nix { };
+  snowflakes = callPackage ./snowflakes.nix { };
   static = callPackage ./static.nix { };
 }
diff --git a/pkgs/servers/web-apps/fluxer/snowflakes.nix b/pkgs/servers/web-apps/fluxer/snowflakes.nix
new file mode 100644
index 000000000000..f543d98e8fa1
--- /dev/null
+++ b/pkgs/servers/web-apps/fluxer/snowflakes.nix
@@ -0,0 +1,32 @@
+{
+  cacert,
+  fetchFromGitHub,
+  rustPlatform,
+  lib,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "fluxer-snowflakes";
+  version = "2026.1001.150225";
+
+  src = fetchFromGitHub {
+    owner = "fluxerapp";
+    repo = "fluxer";
+    tag = "${finalAttrs.pname}@${finalAttrs.version}";
+    hash = "sha256-zs3T9gWmX7RzzpmumZ4OoNFYIKJc16r0yTujC5t8hY4=";
+  };
+
+  cargoLock.lockFile = "${finalAttrs.src}/Cargo.lock";
+  buildAndTestSubdir = "fluxer_snowflakes";
+
+  nativeCheckInputs = [
+    cacert
+  ];
+
+  meta = {
+    description = "Snowflake ID service for Fluxer, a free and open source instant messaging and VoIP chat app";
+    license = lib.licenses.agpl3Only;
+    homepage = "https://github.com/fluxerapp/fluxer";
+    maintainers = [ lib.maintainers.strangeglyph ];
+    mainProgram = "fluxer-snowflakes";
+  };
+})
