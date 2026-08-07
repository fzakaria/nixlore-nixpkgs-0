From: "AnnoyingRains" <annoyingrain5@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mposplit: init at v0.1
Date: Fri, 07 Aug 2026 05:11:40 +0000
Message-ID: <550088.patch.ff25cbc7e0c8@nixpkgs.nixlore.dev>
In-Reply-To: <550088@nixpkgs.nixlore.dev>
References: <550088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550088/commits/ff25cbc7e0c8cf7eb75b6faf016a86267663c8b7
X-GitHub-Login: AnnoyingRain5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mposplit/package.nix | 32 ++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/mp/mposplit/package.nix

diff --git a/pkgs/by-name/mp/mposplit/package.nix b/pkgs/by-name/mp/mposplit/package.nix
new file mode 100644
index 000000000000..d0a1af65e1f8
--- /dev/null
+++ b/pkgs/by-name/mp/mposplit/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mposplit";
+  version = "v0.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "AlbrechtL";
+    repo = "mposplit";
+    rev = "v0.1";
+    hash = "sha256-nrW9yceqdGRHtOs2V4iNHLinVf8cB/QBNzx33FAvB8E=";
+  };
+
+  buildPhase = "gcc -o mposplit mposplit.c";
+  installPhase = "mkdir -p $out/bin; mv mposplit $out/bin/mposplit";
+
+  meta = {
+    description = "A small tool to convert a 3D MPO-file into two JPEG-files.";
+    homepage = "https://github.com/AlbrechtL/mposplit";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.linux;
+    mainProgram = "mposplit";
+    maintainers = with lib.maintainers; [ annoyingrains ];
+  };
+})
