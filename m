From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipewalker: init at 1.1-unstable-2026-03-09
Date: Tue, 09 Jun 2026 15:09:42 +0000
Message-ID: <529976.patch.a552ef79e2b3@nixpkgs.nixlore.dev>
In-Reply-To: <529976@nixpkgs.nixlore.dev>
References: <529976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529976/commits/a552ef79e2b3c7acbfdfa71302c3407f199ed8db
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipewalker/package.nix | 49 ++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/pi/pipewalker/package.nix

diff --git a/pkgs/by-name/pi/pipewalker/package.nix b/pkgs/by-name/pi/pipewalker/package.nix
new file mode 100644
index 000000000000..b9a05d9d6cc0
--- /dev/null
+++ b/pkgs/by-name/pi/pipewalker/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  sdl3,
+  ninja,
+  meson,
+  pkg-config,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pipewalker";
+  version = "1.1-unstable-2026-03-09";
+
+  src = fetchFromGitHub {
+    owner = "artemsen";
+    repo = "pipewalker";
+    rev = "8b23069f430a5ac4eabf231cba2247ddc96488b9";
+    hash = "sha256-56gd2A23+byR5/RfXS0LSwqXrA0zN6iWlpYLz+H29z8=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [ sdl3 ];
+
+  mesonFlags = [
+    "-Dversion=${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Combine components into single circuit puzzle game";
+    homepage = "https://github.com/artemsen/pipewalker/";
+    mainProgram = "pipewalker";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
