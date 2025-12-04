From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] anyrun-provider: init at 25.12.0
Date: Thu, 04 Dec 2025 04:18:09 +0000
Message-ID: <467720.patch.a23481463f62@nixpkgs.nixlore.dev>
In-Reply-To: <467720@nixpkgs.nixlore.dev>
References: <467720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467720/commits/a23481463f624b63a59c308c82c0920785d3f998
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/by-name/an/anyrun-provider/package.nix | 37 +++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/an/anyrun-provider/package.nix

diff --git a/pkgs/by-name/an/anyrun-provider/package.nix b/pkgs/by-name/an/anyrun-provider/package.nix
new file mode 100644
index 000000000000..fae29181f492
--- /dev/null
+++ b/pkgs/by-name/an/anyrun-provider/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "anyrun-provider";
+  version = "25.12.0";
+
+  src = fetchFromGitHub {
+    owner = "anyrun-org";
+    repo = "anyrun-provider";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4rN2vWicM6Pn6eTo3Nu7IB5isbkc9u4arNMnY2+S8iM=";
+  };
+
+  cargoHash = "sha256-xd1FnYsIjWuAYGfqTdRhzje3ALis5VaHIKeImlAjVVI=";
+
+  strictDeps = true;
+  enableParallelBuilding = true;
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Simple program to load Anyrun plugins and interact with them";
+    homepage = "https://github.com/anyrun-org/anyrun-provider";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      khaneliman
+      NotAShelf
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
