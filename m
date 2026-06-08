From: "Artur Sannikov" <git-sign@asannikov.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ucs: init at 0.8.0
Date: Mon, 08 Jun 2026 12:16:41 +0000
Message-ID: <529501.patch.6729df65b7b9@nixpkgs.nixlore.dev>
In-Reply-To: <529501@nixpkgs.nixlore.dev>
References: <529501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529501/commits/6729df65b7b9d9d02fa15706d7630c9ac7767b3a
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uc/ucs/package.nix | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/uc/ucs/package.nix

diff --git a/pkgs/by-name/uc/ucs/package.nix b/pkgs/by-name/uc/ucs/package.nix
new file mode 100644
index 000000000000..6cbbcd4d0abd
--- /dev/null
+++ b/pkgs/by-name/uc/ucs/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+buildGoModule (finalAttrs: {
+  pname = "ucs";
+  version = "0.8.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "vmikk";
+    repo = "ucs";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-cw6hjEwY0f+B6Sqy3dITxebPDy22IOmr/zA/c0ZMK8o=";
+  };
+
+  vendorHash = "sha256-tH//UfQPcPf0Yo5wDINqzBxZG5A7nlGNSW/po9LLe2U=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "UC file summarizer";
+    homepage = "https://github.com/vmikk/ucs";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ artur-sannikov ];
+  };
+})
