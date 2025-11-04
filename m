From: "Ryan Gibb" <ryan@freumh.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commonmeta: init at 0.35.2
Date: Tue, 04 Nov 2025 13:09:26 +0000
Message-ID: <458462.patch.c53c32a5c6c1@nixpkgs.nixlore.dev>
In-Reply-To: <458462@nixpkgs.nixlore.dev>
References: <458462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458462/commits/c53c32a5c6c16b47041f248197abaa04e7eb4708
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commonmeta/package.nix | 37 ++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/co/commonmeta/package.nix

diff --git a/pkgs/by-name/co/commonmeta/package.nix b/pkgs/by-name/co/commonmeta/package.nix
new file mode 100644
index 000000000000..47840808c923
--- /dev/null
+++ b/pkgs/by-name/co/commonmeta/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "commonmeta";
+  version = "0.35.2";
+
+  src = fetchFromGitHub {
+    owner = "front-matter";
+    repo = "commonmeta";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-solx6gVY77FoMMeSv7Sf3ccSIhhTMRjSH/PnDbVNavk=";
+  };
+
+  vendorHash = "sha256-gzEnypW5VD9q3v+1zbI55e2mNIwz4mA0M9W6oh1SX5Y=";
+
+  # The project is pure Go
+  env.CGO_ENABLED = 0;
+
+  # Many tests require access to external APIs (crossref.org, datacite.org, etc.)
+  doCheck = false;
+
+  meta = {
+    description = "Go library and CLI for converting scholarly metadata";
+    longDescription = ''
+      commonmeta is a Go library to implement Commonmeta, the common Metadata Model for Scholarly Metadata. Use commonmeta to convert scholarly metadata in a variety of formats.
+    '';
+    homepage = "https://github.com/front-matter/commonmeta";
+    changelog = "https://github.com/front-matter/commonmeta/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ryangibb ];
+    mainProgram = "commonmeta";
+  };
+})
