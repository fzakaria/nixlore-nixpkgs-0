From: "yaaaarn" <git@yarncat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] primage: init at 0.2.0
Date: Fri, 07 Aug 2026 12:49:51 +0000
Message-ID: <550172.patch.da096d7e7a3c@nixpkgs.nixlore.dev>
In-Reply-To: <550172@nixpkgs.nixlore.dev>
References: <550172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550172/commits/da096d7e7a3c2a98f9cff0949b2cc95eb563bb7e
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/primage/package.nix | 35 +++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/pr/primage/package.nix

diff --git a/pkgs/by-name/pr/primage/package.nix b/pkgs/by-name/pr/primage/package.nix
new file mode 100644
index 000000000000..e935a93b8b9b
--- /dev/null
+++ b/pkgs/by-name/pr/primage/package.nix
@@ -0,0 +1,35 @@
+{
+  rustPlatform,
+  lib,
+  fetchFromGitHub,
+  nasm,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "primage";
+  version = "0.2.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "imfing";
+    repo = "primage";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qfGQ9tJANu+2Hx83hDWzEMXvfGtzDntEVui6AYso4Xo=";
+  };
+
+  cargoHash = "sha256-wSvs5rp2QVJwBSgTAUrhsI7zp14QMTK8bt3DvEOUm44=";
+
+  # for rav1e
+  nativeBuildInputs = [ nasm ];
+
+  meta = {
+    description = "A fast CLI for compressing and converting images";
+    homepage = "https://github.com/imfing/primage";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ yarn ];
+    mainProgram = "primage";
+  };
+})
