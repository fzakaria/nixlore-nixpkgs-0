From: "tdback" <tyler@tdback.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firefighter: init at 1.2.0
Date: Sun, 19 Jul 2026 14:45:25 +0000
Message-ID: <543521.patch.7f0c62387878@nixpkgs.nixlore.dev>
In-Reply-To: <543521@nixpkgs.nixlore.dev>
References: <543521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543521/commits/7f0c623878788f070e743383ee2600143a7636d9
X-GitHub-Login: tdback
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firefighter/package.nix | 26 +++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/fi/firefighter/package.nix

diff --git a/pkgs/by-name/fi/firefighter/package.nix b/pkgs/by-name/fi/firefighter/package.nix
new file mode 100644
index 000000000000..d742b6ff1208
--- /dev/null
+++ b/pkgs/by-name/fi/firefighter/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitLab,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "firefighter";
+  version = "1.2.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    owner = "esr";
+    repo = finalAttrs.pname;
+    tag = finalAttrs.version;
+    hash = "sha256-C3Q/3RipUFfVpMV0Zk9LbTHIqt39zDT3iR9Aspk3Tfc=";
+  };
+
+  cargoHash = "sha256-rQjVS2VLbE8hQzIqqFpiYtUiGAwL4Gh3WbAKGyGFGBM=";
+
+  meta = {
+    description = "Save the houses and trees from a raging, wind-driven forest fire!";
+    homepage = "https://gitlab.com/esr/firefighter";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ tdback ];
+  };
+})
