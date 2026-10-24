From: "Joey" <joeysoroka@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] asciipat: init at 1.7
Date: Sat, 24 Oct 2026 04:04:55 +0000
Message-ID: <578155.patch.c6a239a6ba0a@nixpkgs.nixlore.dev>
In-Reply-To: <578155@nixpkgs.nixlore.dev>
References: <578155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578155/commits/c6a239a6ba0ac392d1676e2594384a6b48faa4da
X-GitHub-Login: Joey574
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

asciipat: readd strictDeps & structuredAttrs
---
 pkgs/by-name/as/asciipat/package.nix | 47 ++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/as/asciipat/package.nix

diff --git a/pkgs/by-name/as/asciipat/package.nix b/pkgs/by-name/as/asciipat/package.nix
new file mode 100644
index 000000000000..22f63921d529
--- /dev/null
+++ b/pkgs/by-name/as/asciipat/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  pkg-config,
+  fetchFromGitHub,
+  libx11,
+  libxi,
+  libpulseaudio,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "asciipat";
+  version = "1.7-unstable-2022-5-22";
+
+  src = fetchFromGitHub {
+    owner = "msokalski";
+    repo = "ascii-patrol";
+    rev = "bd3bd7c4eebddc90c3aa793b14b4a9ff11b2637c";
+    hash = "sha256-0AuZE9s8BJ6QflF0vZ9BN707sT0k/mWc8QYlUAu2lII=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    libx11
+    libxi
+    libpulseaudio
+  ];
+
+  passthru.updateScript = nix-update-script { };
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = {
+    description = "ASCII terminal game inspired by Moon Patrol";
+    homepage = "https://github.com/msokalski/ascii-patrol";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    mainProgram = "asciipat";
+    maintainers = with lib.maintainers; [ Joey574 ];
+  };
+})
