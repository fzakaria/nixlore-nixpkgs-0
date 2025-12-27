From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agneyastra: init at 0-unstable-2025-11-06
Date: Sat, 27 Dec 2025 21:50:35 +0000
Message-ID: <474639.patch.5b518cb9fe6d@nixpkgs.nixlore.dev>
In-Reply-To: <474639@nixpkgs.nixlore.dev>
References: <474639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474639/commits/5b518cb9fe6de6893e74fd9db2b6b13b7f19a3cc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firebase Misconfiguration Detection Toolkit

https://github.com/JA3G3R/agneyastra
---
 pkgs/by-name/ag/agneyastra/package.nix | 34 ++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ag/agneyastra/package.nix

diff --git a/pkgs/by-name/ag/agneyastra/package.nix b/pkgs/by-name/ag/agneyastra/package.nix
new file mode 100644
index 000000000000..02214d465efb
--- /dev/null
+++ b/pkgs/by-name/ag/agneyastra/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule {
+  pname = "agneyastra";
+  version = "0-unstable-2025-11-06";
+
+  src = fetchFromGitHub {
+    owner = "JA3G3R";
+    repo = "agneyastra";
+    # https://github.com/JA3G3R/agneyastra/issues/1
+    rev = "16a90ecc7189e12261a24b88e6d6ac24b7f3b216";
+    hash = "sha256-I3BzHS7D8ZVRLzx8TlUmebw96wTVwSkAAKsDqJ2Ekj8=";
+  };
+
+  vendorHash = "sha256-urAw78X6mY2O+rLdQvA6eubFk7XmzEzPQPKc/QudVTQ=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Firebase Misconfiguration Detection Toolkit";
+    homepage = "https://github.com/JA3G3R/agneyastra";
+    # https://github.com/JA3G3R/agneyastra/issues/2
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "agneyastra";
+  };
+}
