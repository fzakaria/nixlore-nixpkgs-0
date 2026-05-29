From: "mihakrumpestar" <70652456+mihakrumpestar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pkgs: add pkgs/by-name/pa/panix
Date: Fri, 29 May 2026 09:12:36 +0000
Message-ID: <525489.patch.9f7b8384a033@nixpkgs.nixlore.dev>
In-Reply-To: <525489@nixpkgs.nixlore.dev>
References: <525489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525489/commits/9f7b8384a03355c62e0f45f9cd6bb983e1a8c811
X-GitHub-Login: mihakrumpestar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/panix/package.nix | 39 +++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/pa/panix/package.nix

diff --git a/pkgs/by-name/pa/panix/package.nix b/pkgs/by-name/pa/panix/package.nix
new file mode 100644
index 000000000000..c89ad9e11dfb
--- /dev/null
+++ b/pkgs/by-name/pa/panix/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "panix";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "mihakrumpestar";
+    repo = "panix";
+    rev = "v${version}";
+    hash = "sha256-Nran1Kop3BXYcUFoAb97WUOOL20PqAFA4sq3N/utv2U=";
+  };
+
+  subPackages = [ "cmd/panix" ];
+
+  flags = [ "-trimpath" ];
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  env.CGO_ENABLED = 0;
+
+  vendorHash = "sha256-S1lLVTo03NH3beLeduyyHBdPZohntCAD05E6myHIwj0=";
+
+  meta = with lib; {
+    description = "Universal NixOS Deployment Tool";
+    homepage = "https://github.com/mihakrumpestar/panix";
+    changelog = "https://github.com/mihakrumpestar/panix/releases/tag/v${version}";
+    license = licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ mihakrumpestar ];
+    platforms = platforms.all;
+    mainProgram = "panix";
+  };
+}
