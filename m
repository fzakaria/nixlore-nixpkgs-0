From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sizelint: init at 0.1.1
Date: Thu, 17 Jul 2025 13:11:19 +0000
Message-ID: <426100.patch.6dad38439b8e@nixpkgs.nixlore.dev>
In-Reply-To: <426100@nixpkgs.nixlore.dev>
References: <426100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426100/commits/6dad38439b8e503d236691ff0a8d5aef30633fe5
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sizelint/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/si/sizelint/package.nix

diff --git a/pkgs/by-name/si/sizelint/package.nix b/pkgs/by-name/si/sizelint/package.nix
new file mode 100644
index 000000000000..19d8e57fedd6
--- /dev/null
+++ b/pkgs/by-name/si/sizelint/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "sizelint";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "a-kenji";
+    repo = "sizelint";
+    tag = "v${version}";
+    hash = "sha256-bFOe8zrWzfIPzOn6NAHD5y943/v8cwCMzC2pTPEUi2Q=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-h5NJXxiGe3TIFt2aa08XAxPB2rtuBva/6GEhajin4OE=";
+
+  meta = {
+    description = "Lint your file tree based on file sizes";
+    homepage = "https://github.com/a-kenji/sizelint";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ a-kenji ];
+    mainProgram = "sizelint";
+  };
+}
