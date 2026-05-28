From: "gusahlg" <gusahlg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gharial: init at 0.2.0
Date: Thu, 28 May 2026 18:15:51 +0000
Message-ID: <525306.patch.e81c38efaf9f@nixpkgs.nixlore.dev>
In-Reply-To: <525306@nixpkgs.nixlore.dev>
References: <525306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525306/commits/e81c38efaf9f929fc5bc3a64114d3526919db840
X-GitHub-Login: gusahlg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     |  6 +++++
 pkgs/by-name/gh/gharial/package.nix | 38 +++++++++++++++++++++++++++++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/gh/gharial/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0e1a02dadd68..04beb61c8c31 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -31074,5 +31074,11 @@
     githubId = 59917878;
     name = "Mathias Zhang";
   };
+  gusahlg = {
+    name = "Gustav Ahlgren";
+    email = "gustav@ahlgren.nu";
+    github = "gusahlg";
+    githubId = 209215577;
+  };
   # keep-sorted end
 }
diff --git a/pkgs/by-name/gh/gharial/package.nix b/pkgs/by-name/gh/gharial/package.nix
new file mode 100644
index 000000000000..c9d736e79769
--- /dev/null
+++ b/pkgs/by-name/gh/gharial/package.nix
@@ -0,0 +1,38 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, pkg-config
+, wayland
+,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "gharial";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "gusahlg";
+    repo = "gharial";
+    rev = "v${version}";
+    hash = "sha256-Xlu4KxN4jo7msCWFXE7iQCMipe7XTsQRNkP7bDPfzVo=";
+  };
+
+  cargoHash = "sha256-Fqhgdqs7xXmd6Bpg7kYLWLiu+Yn4JTbMtJo4iLLFcIs=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    wayland
+  ];
+
+  meta = {
+    description = "Minimal external window manager for the river Wayland compositor";
+    homepage = "https://github.com/gusahlg/gharial";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gusahlg ];
+    mainProgram = "gharial";
+    platforms = lib.platforms.linux;
+  };
+}
+
