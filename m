From: "NIXOS, Generic Local" <nix@nixos.local>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wiki-go: init at 1.8.4
Date: Sun, 18 Jan 2026 06:35:48 +0000
Message-ID: <481239.patch.00e892c945b9@nixpkgs.nixlore.dev>
In-Reply-To: <481239@nixpkgs.nixlore.dev>
References: <481239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481239/commits/00e892c945b911a059ec54dd7979567acc5fd752
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wiki-go/package.nix | 32 +++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/wi/wiki-go/package.nix

diff --git a/pkgs/by-name/wi/wiki-go/package.nix b/pkgs/by-name/wi/wiki-go/package.nix
new file mode 100644
index 000000000000..88f2b0c9ad69
--- /dev/null
+++ b/pkgs/by-name/wi/wiki-go/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "wiki-go";
+  version = "1.8.4";
+
+  src = fetchFromGitHub {
+    owner = "leomoon-studios";
+    repo = "wiki-go";
+    tag = "v${version}";
+    hash = "sha256-bZ1lOLjlx0wxpjM/baBiWljBonv62N7sVQjeiSc975k=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "A modern, feature-rich, databaseless flat-file wiki platform built with Go";
+    homepage = "https://github.com/leomoon-studios/wiki-go";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ paepcke ];
+    mainProgram = "wiki-go";
+  };
+}
