From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avdl: init 0.1.5+1.12.1
Date: Mon, 09 Feb 2026 19:05:35 +0000
Message-ID: <488829.patch.88da5fc10f60@nixpkgs.nixlore.dev>
In-Reply-To: <488829@nixpkgs.nixlore.dev>
References: <488829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488829/commits/88da5fc10f60fb0ec1010957876101ae386b2a62
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avdl/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/av/avdl/package.nix

diff --git a/pkgs/by-name/av/avdl/package.nix b/pkgs/by-name/av/avdl/package.nix
new file mode 100644
index 000000000000..800cc1bf9e70
--- /dev/null
+++ b/pkgs/by-name/av/avdl/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "avdl";
+  version = "0.1.5+1.12.1";
+
+  src = fetchFromGitHub {
+    owner = "jonhoo";
+    repo = "avdl";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-/YGDtezPMMdogk8eGoHgqt8B0t6SNA3TVqroLOOANxs=";
+    fetchSubmodules = true;
+  };
+
+  cargoHash = "sha256-QPC58tt7e8O/KJyE3c5mdLMyEt37hKG9lEDBs47prAQ=";
+
+  meta = {
+    description = "Rust port of avro-tools' IDL tooling";
+    homepage = "https://github.com/jonhoo/avdl";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ck3d ];
+    mainProgram = "avdl";
+  };
+})
