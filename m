From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mini-pqc: init at 0.1.5-unstable-2025-09-17
Date: Fri, 06 Mar 2026 11:54:18 +0000
Message-ID: <497192.patch.32e65f40a7f2@nixpkgs.nixlore.dev>
In-Reply-To: <497192@nixpkgs.nixlore.dev>
References: <497192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497192/commits/32e65f40a7f262131de919927e860ccd5f5175d4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Command-line tool that helps to assess quantum readiness

https://github.com/oferzinger/mini-pqc-scanner
---
 pkgs/by-name/mi/mini-pqc/package.nix | 36 ++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/mi/mini-pqc/package.nix

diff --git a/pkgs/by-name/mi/mini-pqc/package.nix b/pkgs/by-name/mi/mini-pqc/package.nix
new file mode 100644
index 000000000000..fa5a0133c575
--- /dev/null
+++ b/pkgs/by-name/mi/mini-pqc/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mini-pqc";
+  version = "0.1.5-unstable-2025-09-17";
+
+  src = fetchFromGitHub {
+    owner = "oferzinger";
+    repo = "mini-pqc-scanner";
+    rev = "c9c730397109f8a5a73201b4ba958aa437571279";
+    hash = "sha256-l+Wu4iDjjupMY4EFRdZfy7mZ6n6eKFvv16bs89FG2o8=";
+  };
+
+  vendorHash = "sha256-UO22uxPV8fqGix/8Nx5mLIQl8Y7fWE8ze7fbtoAehJE=";
+
+  ldflags = [
+    "-s"
+    "-X=main.version=${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    mv $out/bin/cmd $out/bin/$pname
+  '';
+
+  meta = {
+    description = "Command-line tool that helps to assess quantum readiness";
+    homepage = "https://github.com/oferzinger/mini-pqc-scanner";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "mini-pqc";
+  };
+})
