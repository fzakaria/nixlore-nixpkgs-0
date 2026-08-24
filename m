From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seednaut: init at v0.1.1
Date: Mon, 24 Aug 2026 20:31:02 +0000
Message-ID: <556195.patch.0c15fd8d8fd8@nixpkgs.nixlore.dev>
In-Reply-To: <556195@nixpkgs.nixlore.dev>
References: <556195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556195/commits/0c15fd8d8fd8034409c536172efad3c3e7696f19
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seednaut/package.nix | 39 ++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/se/seednaut/package.nix

diff --git a/pkgs/by-name/se/seednaut/package.nix b/pkgs/by-name/se/seednaut/package.nix
new file mode 100644
index 000000000000..983d2b654b98
--- /dev/null
+++ b/pkgs/by-name/se/seednaut/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "seednaut";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "Baltram";
+    repo = "seednaut";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wyMOZQPJPSqLl4tzC5NELoe81aJZSOurifi62v1+jcQ=";
+  };
+
+  cargoHash = "sha256-1GZ7ZoiGKEQGN2AQFcz/YXpcqg3iYLRSzl2GfTmGk8g=";
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Inspect, verify and extract files from Seedvault Android backups";
+    longDescription = ''
+      A command-line and terminal UI utility for Seedvault, the backup
+      mechanism integrated by Android distributions such as CalyxOS,
+      GrapheneOS, iodéOS, LineageOS and /e/OS. It works fully offline and
+      supports the current backup formats (v2 app backup, v0 file backup),
+      allowing backups to be verified, explored and extracted off-device.
+    '';
+    homepage = "https://github.com/Baltram/seednaut";
+    changelog = "https://github.com/Baltram/seednaut/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    mainProgram = "seednaut";
+    maintainers = with lib.maintainers; [ _6543 ];
+  };
+})
