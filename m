From: "markhakansson" <mark.hakansson@kiteshield.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mdbook-bib: init at 0.5.2
Date: Wed, 01 Apr 2026 06:00:28 +0000
Message-ID: <505562.patch.0e0ba2f5410d@nixpkgs.nixlore.dev>
In-Reply-To: <505562@nixpkgs.nixlore.dev>
References: <505562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505562/commits/0e0ba2f5410d2ef7f85c33eb3782ce3d5b2fae6b
X-GitHub-Login: markhakansson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ulysses Zhan <ulysseszhan@pm.me>
---
 pkgs/by-name/md/mdbook-bib/package.nix | 39 ++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/md/mdbook-bib/package.nix

diff --git a/pkgs/by-name/md/mdbook-bib/package.nix b/pkgs/by-name/md/mdbook-bib/package.nix
new file mode 100644
index 000000000000..8f6955dbba22
--- /dev/null
+++ b/pkgs/by-name/md/mdbook-bib/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mdbook-bib";
+  version = "0.5.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "francisco-perez-sorrosal";
+    repo = "mdbook-bib";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xgGJYnOYUuxHs2sXzYKSZd0jLm/x/PoPsNHQcWpXkn8=";
+  };
+
+  cargoHash = "sha256-QyP+Mw/95NvjaAkr5eoeC49nLXCE9/TMPIWahJayqBQ=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  meta = {
+    description = "mdBook plugin for creating a bibliography & citations in your books";
+    homepage = "https://github.com/francisco-perez-sorrosal/mdbook-bib";
+    changelog = "https://github.com/francisco-perez-sorrosal/mdbook-bib/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ markhakansson ];
+    mainProgram = "mdbook-bib";
+  };
+})
