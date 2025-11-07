From: "Tom Vincent" <git@tlvince.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex-acp: init at 0.3.14
Date: Fri, 07 Nov 2025 13:26:16 +0000
Message-ID: <459454.patch.d7e539184567@nixpkgs.nixlore.dev>
In-Reply-To: <459454@nixpkgs.nixlore.dev>
References: <459454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459454/commits/d7e539184567f12a501fe2e72790b807154d522f
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex-acp/package.nix | 41 +++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/co/codex-acp/package.nix

diff --git a/pkgs/by-name/co/codex-acp/package.nix b/pkgs/by-name/co/codex-acp/package.nix
new file mode 100644
index 000000000000..8e851648d786
--- /dev/null
+++ b/pkgs/by-name/co/codex-acp/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "codex-acp";
+  version = "0.3.14";
+
+  src = fetchFromGitHub {
+    owner = "zed-industries";
+    repo = "codex-acp";
+    tag = "v${version}";
+    hash = "sha256-tbAR5U02SSbceb0z8hkjMS5W78BVbX3mSSMUv3oysG4=";
+  };
+
+  cargoHash = "sha256-7N0S8vnG/QzkGHJG7BGQfUSVf0kXxv0tjTaJPkTojPk=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "An ACP-compatible coding agent powered by Codex";
+    homepage = "https://github.com/zed-industries/codex-acp";
+    changelog = "https://github.com/zed-industries/codex-acp/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ tlvince ];
+    platforms = platforms.unix;
+    sourceProvenance = with sourceTypes; [ fromSource ];
+    mainProgram = "codex-acp";
+  };
+}
