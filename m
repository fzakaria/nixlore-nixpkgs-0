From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/56] fluxer-unfurl: init at 2026.1001.150204
Date: Wed, 14 Oct 2026 17:10:41 +0000
Message-ID: <574069.patch.f0a471f0e9a7@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/f0a471f0e9a701a64869faec03622becb8ca1999
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/default.nix |  1 +
 pkgs/servers/web-apps/fluxer/unfurl.nix  | 32 ++++++++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/servers/web-apps/fluxer/unfurl.nix

diff --git a/pkgs/servers/web-apps/fluxer/default.nix b/pkgs/servers/web-apps/fluxer/default.nix
index 410b24759a99..62c3ddf6b334 100644
--- a/pkgs/servers/web-apps/fluxer/default.nix
+++ b/pkgs/servers/web-apps/fluxer/default.nix
@@ -10,5 +10,6 @@
   push = callPackage ./push.nix { };
   snowflakes = callPackage ./snowflakes.nix { };
   static = callPackage ./static.nix { };
+  unfurl = callPackage ./unfurl.nix { };
   users = callPackage ./users.nix { };
 }
diff --git a/pkgs/servers/web-apps/fluxer/unfurl.nix b/pkgs/servers/web-apps/fluxer/unfurl.nix
new file mode 100644
index 000000000000..c5013ef28985
--- /dev/null
+++ b/pkgs/servers/web-apps/fluxer/unfurl.nix
@@ -0,0 +1,32 @@
+{
+  cacert,
+  fetchFromGitHub,
+  rustPlatform,
+  lib,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "fluxer-unfurl";
+  version = "2026.1001.150204";
+
+  src = fetchFromGitHub {
+    owner = "fluxerapp";
+    repo = "fluxer";
+    tag = "${finalAttrs.pname}@${finalAttrs.version}";
+    hash = "sha256-zs3T9gWmX7RzzpmumZ4OoNFYIKJc16r0yTujC5t8hY4=";
+  };
+
+  cargoLock.lockFile = "${finalAttrs.src}/Cargo.lock";
+  buildAndTestSubdir = "fluxer_unfurl";
+
+  nativeCheckInputs = [
+    cacert
+  ];
+
+  meta = {
+    description = "Link unfurl and embed service for Fluxer, a free and open source instant messaging and VoIP chat app";
+    license = lib.licenses.agpl3Only;
+    homepage = "https://github.com/fluxerapp/fluxer";
+    maintainers = [ lib.maintainers.strangeglyph ];
+    mainProgram = "fluxer-unfurl";
+  };
+})
