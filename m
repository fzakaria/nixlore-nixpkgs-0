From: "Yujonpradhananga" <yujonpradhan123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lnreader: init at 1.0
Date: Fri, 13 Feb 2026 13:10:19 +0000
Message-ID: <490109.patch.065f20904fee@nixpkgs.nixlore.dev>
In-Reply-To: <490109@nixpkgs.nixlore.dev>
References: <490109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490109/commits/065f20904fee4ee00f59b2738e2a7b32505e1c40
X-GitHub-Login: Yujonpradhananga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ln/lnreader/package.nix | 43 ++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ln/lnreader/package.nix

diff --git a/pkgs/by-name/ln/lnreader/package.nix b/pkgs/by-name/ln/lnreader/package.nix
new file mode 100644
index 000000000000..06cf04be4fb1
--- /dev/null
+++ b/pkgs/by-name/ln/lnreader/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  mupdf,
+  pkg-config,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "lnreader";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "Yujonpradhananga";
+    repo = "CLI-PDF-EPUB-reader";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-JeVS0wnShlD4+UfnMsuHMYi6R7pse4Gvh0PdREwmG6k=";
+  };
+
+  vendorHash = "sha256-66rqTJeV6u4aVciifp41n2onx81w9KE0PGYHlVwsl54=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    mupdf
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Lightweight, fast and responsive terminal PDF/EPUB viewer with image support";
+    homepage = "https://github.com/Yujonpradhananga/CLI-PDF-EPUB-reader";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yujonpradhananga ];
+    mainProgram = "lnreader";
+    platforms = lib.platforms.unix;
+  };
+})
