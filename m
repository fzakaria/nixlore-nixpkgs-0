From: "fluddsskark" <129863335+fluddsskark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] notblood: init at 0.9.0
Date: Sat, 30 May 2026 08:12:11 +0000
Message-ID: <525870.patch.48088abcc26b@nixpkgs.nixlore.dev>
In-Reply-To: <525870@nixpkgs.nixlore.dev>
References: <525870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525870/commits/48088abcc26bbeca798a25a79c5f2d594cec5e65
X-GitHub-Login: fluddsskark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add derivation for NotBlood game with necessary build inputs and metadata.
---
 pkgs/by-name/no/notblood/package.nix | 41 ++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/no/notblood/package.nix

diff --git a/pkgs/by-name/no/notblood/package.nix b/pkgs/by-name/no/notblood/package.nix
new file mode 100644
index 000000000000..9b5f9cce6a5a
--- /dev/null
+++ b/pkgs/by-name/no/notblood/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  SDL2,
+  perl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dethrace";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "clipmove";
+    repo = "NotBlood";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+e7019a60afc17898f55ad781d619e562173e7fc7=";
+    fetchSubmodules = true;
+  };
+
+  buildInputs = [ SDL2 ];
+  nativeBuildInputs = [
+    cmake
+    perl
+    libflac
+  ];
+
+  installPhase = ''
+    install -Dm755 dethrace $out/bin/dethrace
+  '';
+
+  meta = {
+    homepage = "https://github.com/clipmove/NotBlood";
+    description = "Gameplay Mod of NBlood";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ fluddsskark ];
+    mainProgram = "notblood";
+  };
+})
