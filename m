From: "GreatNateDev" <Nate@pelmel.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cruise: init at 1.1.0
Date: Sun, 12 Oct 2025 07:29:49 +0000
Message-ID: <451256.patch.943fc11803ff@nixpkgs.nixlore.dev>
In-Reply-To: <451256@nixpkgs.nixlore.dev>
References: <451256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451256/commits/943fc11803ff8ef69c0674cce5d1948020fca842
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5aabe811772127c7f8bcfa096dde84821777a3cd)
---
 pkgs/by-name/cr/cruise/package.nix | 31 ++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/cr/cruise/package.nix

diff --git a/pkgs/by-name/cr/cruise/package.nix b/pkgs/by-name/cr/cruise/package.nix
new file mode 100644
index 000000000000..087e97b4feef
--- /dev/null
+++ b/pkgs/by-name/cr/cruise/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "cruise";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "NucleoFusion";
+    repo = "cruise";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0xIugbLlKlMODbMvsFzQXjKNNGY61tF4P/0loPlfs6o=";
+  };
+
+  vendorHash = "sha256-Zx1rZl5ljlsBNV1eQKPtQ+SgJV9l5rS8hwBe8nX9dYQ=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "TUI for managing Docker containers, images, volumes, networks, and more";
+    homepage = "https://github.com/NucleoFusion/cruise";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ greatnatedev ];
+    mainProgram = "cruise";
+    platforms = lib.platforms.linux;
+  };
+})
