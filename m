From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/56] fluxer-users: init at 2026.1002.162104
Date: Wed, 14 Oct 2026 17:10:38 +0000
Message-ID: <574069.patch.682e11a8a700@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/682e11a8a70033273f576dd23cd93da13740ef64
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/default.nix |  1 +
 pkgs/servers/web-apps/fluxer/users.nix   | 36 ++++++++++++++++++++++++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/servers/web-apps/fluxer/users.nix

diff --git a/pkgs/servers/web-apps/fluxer/default.nix b/pkgs/servers/web-apps/fluxer/default.nix
index f825d77ada4f..357554410675 100644
--- a/pkgs/servers/web-apps/fluxer/default.nix
+++ b/pkgs/servers/web-apps/fluxer/default.nix
@@ -8,4 +8,5 @@
   push = callPackage ./push.nix { };
   snowflakes = callPackage ./snowflakes.nix { };
   static = callPackage ./static.nix { };
+  users = callPackage ./users.nix { };
 }
diff --git a/pkgs/servers/web-apps/fluxer/users.nix b/pkgs/servers/web-apps/fluxer/users.nix
new file mode 100644
index 000000000000..54117ef83f6c
--- /dev/null
+++ b/pkgs/servers/web-apps/fluxer/users.nix
@@ -0,0 +1,36 @@
+{
+  cacert,
+  fetchFromGitHub,
+  rustPlatform,
+  lib,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "fluxer-users";
+  version = "2026.1002.162104";
+
+  src = fetchFromGitHub {
+    owner = "fluxerapp";
+    repo = "fluxer";
+    tag = "${finalAttrs.pname}@${finalAttrs.version}";
+    hash = "sha256-5e0fVr4DTvvajjB0vaT+1j1XsZ0pQ4FA9ieSca9MqjY=";
+  };
+
+  cargoLock.lockFile = "${finalAttrs.src}/Cargo.lock";
+  cargoBuildFlags = [
+    "--features"
+    "scylla"
+  ];
+  buildAndTestSubdir = "fluxer_users";
+
+  nativeCheckInputs = [
+    cacert
+  ];
+
+  meta = {
+    description = "User storage service for Fluxer, a free and open source instant messaging and VoIP chat app";
+    license = lib.licenses.agpl3Only;
+    homepage = "https://github.com/fluxerapp/fluxer";
+    maintainers = [ lib.maintainers.strangeglyph ];
+    mainProgram = "fluxer-users";
+  };
+})
