From: "frederickshen" <frederickshen@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] oxidns: init at 1.6.1
Date: Wed, 21 Oct 2026 07:26:59 +0000
Message-ID: <576717.patch.468b15cf96ad@nixpkgs.nixlore.dev>
In-Reply-To: <576717@nixpkgs.nixlore.dev>
References: <576717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576717/commits/468b15cf96adb21ed0ba37d3aac98bf5edca88f1
X-GitHub-Login: FrdrCkII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxidns/package.nix | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ox/oxidns/package.nix

diff --git a/pkgs/by-name/ox/oxidns/package.nix b/pkgs/by-name/ox/oxidns/package.nix
new file mode 100644
index 000000000000..fdfa4460ee80
--- /dev/null
+++ b/pkgs/by-name/ox/oxidns/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "oxidns";
+  version = "1.6.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "svenshi";
+    repo = "oxidns";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AJ1ZjX++5vXbuW6ongxr11yTuBO+MQEHN5lKXT9B9UQ=";
+  };
+
+  cargoHash = "sha256-giGgqdCNY1T/8cY6V1q0BxrGb3ApIGvnzJcWEa7dUMM=";
+
+  # Most tests need the internet
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A high-performance, programmable DNS engine in Rust with flexible pipeline-based routing";
+    homepage = "https://github.com/svenshi/oxidns";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "oxidns";
+  };
+})
