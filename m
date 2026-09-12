From: "Tobias Frischmann" <tobias.frischmann@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-pretty: init at 0.3.0
Date: Sat, 12 Sep 2026 11:24:34 +0000
Message-ID: <562565.patch.1b5faa424c60@nixpkgs.nixlore.dev>
In-Reply-To: <562565@nixpkgs.nixlore.dev>
References: <562565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562565/commits/1b5faa424c602661a6f1c3e3ec2b1b3cf0c8434b
X-GitHub-Login: ToBinio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-pretty/package.nix | 29 ++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-pretty/package.nix

diff --git a/pkgs/by-name/ca/cargo-pretty/package.nix b/pkgs/by-name/ca/cargo-pretty/package.nix
new file mode 100644
index 000000000000..46836ba1d700
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-pretty/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "cargo-pretty";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "romancitodev";
+    repo = "cargo-pretty";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-6Nv/Yo2Z10YbEnqYGWwN3AxnJfv1aXPvn/JAcZ87Y4k=";
+  };
+
+  cargoHash = "sha256-d9u8pyxzx+SNvQiCobTMul+KSuXMkGc//GAtBKIWd6k=";
+
+  meta = {
+    description = "Cargo build wrapper with a live, animated status view";
+    mainProgram = "cargo-pretty";
+    homepage = "https://github.com/romancitodev/cargo-pretty";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tobinio ];
+  };
+})
