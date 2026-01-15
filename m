From: "Rhydian Jenkins" <rhydz@mens.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apix: init at 1.0.0
Date: Thu, 15 Jan 2026 16:44:42 +0000
Message-ID: <480417.patch.573c12d31b1b@nixpkgs.nixlore.dev>
In-Reply-To: <480417@nixpkgs.nixlore.dev>
References: <480417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480417/commits/573c12d31b1b60e5853236c4153e8615ca60eff4
X-GitHub-Login: RhydianJenkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apix/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/ap/apix/package.nix

diff --git a/pkgs/by-name/ap/apix/package.nix b/pkgs/by-name/ap/apix/package.nix
new file mode 100644
index 000000000000..37d348c1697c
--- /dev/null
+++ b/pkgs/by-name/ap/apix/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "apix";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "rhydianjenkins";
+    repo = "apix";
+    rev = "v${version}";
+    sha256 = "sha256-UrXrear0HenwulQnuwu3aOYidMePPMwxCBjt1h7cbZY=";
+  };
+
+  vendorHash = "sha256-QFHmy/lYqPzhLxV3Cvi7p4AHtj+aiO0zggHCBNa3A28=";
+
+  meta = {
+    description = "A cli http client for managing/consuming multiple API domains";
+    mainProgram = "apix";
+    homepage = "https://github.com/rhydianjenkins/apix";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      rhydianjenkins
+    ];
+  };
+}
