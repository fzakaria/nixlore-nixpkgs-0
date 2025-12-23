From: "Max Siling" <root@goldstein.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arborium: init at 2.4.5
Date: Tue, 23 Dec 2025 09:57:07 +0000
Message-ID: <473536.patch.933867c44dca@nixpkgs.nixlore.dev>
In-Reply-To: <473536@nixpkgs.nixlore.dev>
References: <473536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473536/commits/933867c44dcaf82d08d24983506b9297662b091c
X-GitHub-Login: GoldsteinE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arborium/package.nix | 29 ++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ar/arborium/package.nix

diff --git a/pkgs/by-name/ar/arborium/package.nix b/pkgs/by-name/ar/arborium/package.nix
new file mode 100644
index 000000000000..486d094e0039
--- /dev/null
+++ b/pkgs/by-name/ar/arborium/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "arborium";
+  version = "2.4.5";
+
+  src = fetchCrate {
+    inherit (finalAttrs) version;
+    pname = "arborium-cli";
+    hash = "sha256-ANrR02kRYQEW/Q/ZqiU0tNZOaYWzrcfBlkcZVas24rU=";
+  };
+
+  cargoHash = "sha256-PND0pPJhaysL0g2poiPIOC9jLdb1AeIaNqX5rp9XLcA=";
+
+  meta = {
+    description = "A terminal-friendly syntax highlighter powered by Tree-sitter";
+    mainProgram = "arborium";
+    homepage = "https://arborium.bearcove.eu";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ GoldsteinE ];
+  };
+})
