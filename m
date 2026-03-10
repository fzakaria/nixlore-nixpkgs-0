From: "Soumadip Das" <soumadip@zohomail.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] autotitle: init at 1.13.0
Date: Tue, 10 Mar 2026 16:36:35 +0000
Message-ID: <498585.patch.2fafd8b03e7d@nixpkgs.nixlore.dev>
In-Reply-To: <498585@nixpkgs.nixlore.dev>
References: <498585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498585/commits/2fafd8b03e7d3434b9c9614f76ba3ef9f30cec29
X-GitHub-Login: soymadip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autotitle/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/au/autotitle/package.nix

diff --git a/pkgs/by-name/au/autotitle/package.nix b/pkgs/by-name/au/autotitle/package.nix
new file mode 100644
index 000000000000..e0561ab69f94
--- /dev/null
+++ b/pkgs/by-name/au/autotitle/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "autotitle";
+  version = "1.13.0";
+  meta = with lib; {
+    description = "A CLI tool and Go library for automatically renaming media files";
+    homepage = "https://github.com/mydehq/autotitle";
+    license = licenses.gpl3;
+    mainProgram = "autotitle";
+    maintainers = with maintainers; [ ]; # Add your Nixpkgs username here
+  };
+
+  src = fetchFromGitHub {
+    owner = "mydehq";
+    repo = "autotitle";
+    rev = "v${version}";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="; # TODO: replace with actual hash from nix build
+  };
+
+  vendorHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="; # TODO: replace with actual vendorHash from nix build
+
+}
