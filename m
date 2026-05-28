From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] redisjson: init at 8.10.0
Date: Thu, 28 May 2026 14:26:08 +0000
Message-ID: <525226.patch.3cb9462edc2f@nixpkgs.nixlore.dev>
In-Reply-To: <525226@nixpkgs.nixlore.dev>
References: <525226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525226/commits/3cb9462edc2f51e3fe963901476a0cb74cdfd210
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redisjson/package.nix | 40 +++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/re/redisjson/package.nix

diff --git a/pkgs/by-name/re/redisjson/package.nix b/pkgs/by-name/re/redisjson/package.nix
new file mode 100644
index 000000000000..1e417dd4d0a1
--- /dev/null
+++ b/pkgs/by-name/re/redisjson/package.nix
@@ -0,0 +1,40 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  redis,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "redisjson";
+  version = "8.10.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "RedisJSON";
+    repo = "RedisJSON";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MHqznHladN0UhXdqptK5+B6dRxOy/znG7FtEByDzyyY=";
+  };
+
+  cargoHash = "sha256-yRp1DFAGyy3pJS0jRlvHGy1eLYz6IE2pi+f58CqRgIY=";
+
+  nativeBuildInputs = [
+    rustPlatform.bindgenHook
+  ];
+
+  # Try to keep redis modules in sync with the version of redis.
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=${redis.version}" ];
+  };
+
+  meta = {
+    description = "JSON data type for Redis";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "jsonpath";
+    platforms = lib.platforms.all;
+    teams = [ lib.teams.redis ];
+  };
+})
