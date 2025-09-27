From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pacman4console: init at 1.3
Date: Sat, 27 Sep 2025 14:59:33 +0000
Message-ID: <446666.patch.79fdcd265771@nixpkgs.nixlore.dev>
In-Reply-To: <446666@nixpkgs.nixlore.dev>
References: <446666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446666/commits/79fdcd26577177f727b3827ad2a4791dc2c5f0f8
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pacman4console/package.nix | 46 ++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/pa/pacman4console/package.nix

diff --git a/pkgs/by-name/pa/pacman4console/package.nix b/pkgs/by-name/pa/pacman4console/package.nix
new file mode 100644
index 000000000000..74382dd6755f
--- /dev/null
+++ b/pkgs/by-name/pa/pacman4console/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ncurses,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pacman4console";
+  version = "1.3";
+
+  src = fetchFromGitHub {
+    owner = "YoctoForBeaglebone";
+    repo = "pacman4console";
+    rev = "ddc229c3478b43b572cef4fc09bb1580f00a1e74";
+    hash = "sha256-kdf9zzlz6jv6ZvRVVwFNQ7F4TjBCsy+G+aZfWMOwkQ8=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail 'gcc ' '$(CC) '
+  '';
+
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  buildInputs = [ ncurses ];
+
+  makeFlags = [
+    "prefix=${placeholder "out"}"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-std=gnu89"
+  ];
+
+  meta = {
+    description = "Console version of Pac-Man";
+    homepage = "https://github.com/YoctoForBeaglebone/pacman4console";
+    changelog = "https://github.com/YoctoForBeaglebone/pacman4console/blob/master/ChangeLog";
+    license = lib.licenses.gpl2Only;
+    mainProgram = "pacman";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ Zaczero ];
+  };
+})
