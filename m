From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] con-ron: init at 0.1.0-unstable-2026-10-05
Date: Fri, 27 Nov 2026 10:24:54 +0000
Message-ID: <594052.patch.1dd786a29db0@nixpkgs.nixlore.dev>
In-Reply-To: <594052@nixpkgs.nixlore.dev>
References: <594052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594052/commits/1dd786a29db07f119b822d253e654c87149a6a91
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/con-ron/package.nix | 30 +++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/co/con-ron/package.nix

diff --git a/pkgs/by-name/co/con-ron/package.nix b/pkgs/by-name/co/con-ron/package.nix
new file mode 100644
index 000000000000..601a89b6f7bd
--- /dev/null
+++ b/pkgs/by-name/co/con-ron/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "con-ron";
+  version = "0.1.0-unstable-2026-10-05";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "leanprover";
+    repo = "con-ron";
+    # https://github.com/leanprover/lean4/blob/v{version}/src/CMakeLists.txt
+    rev = "dd8d8218892c871276b1e569d3decbb368bba1b6";
+    hash = "sha256-zoUlAhoZeQ4rEb+hOI/kS2MV/82ytdl1lLuXHFq2ogw=";
+  };
+
+  cargoHash = "sha256-cxUCIOZDmZ1F2YoNQ2+C5XRUxPowGHZdVJ7ZPhnOjUc=";
+
+  meta = with lib; {
+    description = "Rust port of con-leche";
+    homepage = "https://github.com/leanprover/con-ron";
+    license = lib.licenses.asl20;
+    mainProgram = "con-ron";
+    maintainers = with maintainers; [ stephen-huan ];
+  };
+})
