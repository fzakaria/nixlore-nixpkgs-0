From: "vernalan" <vernalan01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] termrex: init at 1.0.2
Date: Wed, 13 May 2026 01:42:16 +0000
Message-ID: <519610.patch.fa350bc45e8e@nixpkgs.nixlore.dev>
In-Reply-To: <519610@nixpkgs.nixlore.dev>
References: <519610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519610/commits/fa350bc45e8ed9b9d0f6993a1ecb8578c9621dd6
X-GitHub-Login: vernalan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termrex/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/te/termrex/package.nix

diff --git a/pkgs/by-name/te/termrex/package.nix b/pkgs/by-name/te/termrex/package.nix
new file mode 100644
index 000000000000..b951dec49121
--- /dev/null
+++ b/pkgs/by-name/te/termrex/package.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "termrex";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "SATYADAHAL";
+    repo = "termrex";
+    rev = "18d381ad9edbeced1386d45b8d7fd3d6c7333876";
+    hash = "sha256-5CzfnNgc9tUqQ+Xx+AEGIflaOeVGbD/OgZ5U6S8wTsI=";
+  };
+
+  enableParallelBuilding = true;
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "BINDIR=$(out)/bin"
+  ];
+
+  meta = {
+    description = "Terminal-based Chrome Dino Runner clone";
+    homepage = "https://github.com/SATYADAHAL/termrex";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ vernalan ];
+    mainProgram = "termrex";
+    platforms = lib.platforms.all;
+  };
+})
