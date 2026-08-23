From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxish: init at 0.1.0
Date: Sun, 23 Aug 2026 17:52:04 +0000
Message-ID: <555809.patch.2f0adaba59d8@nixpkgs.nixlore.dev>
In-Reply-To: <555809@nixpkgs.nixlore.dev>
References: <555809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555809/commits/2f0adaba59d88debb0815a63ff3d6a63891fe315
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxish/package.nix | 42 +++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ox/oxish/package.nix

diff --git a/pkgs/by-name/ox/oxish/package.nix b/pkgs/by-name/ox/oxish/package.nix
new file mode 100644
index 000000000000..eef1d21eae57
--- /dev/null
+++ b/pkgs/by-name/ox/oxish/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  openssh,
+  writableTmpDirAsHomeHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "oxish";
+  version = "0.1.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "djc";
+    repo = "oxish";
+    tag = finalAttrs.version;
+    hash = "sha256-QARW2KRrr/7UBgcj8YNYP07aaMOQqApfBw6O+XKcJ7U=";
+  };
+
+  cargoHash = "sha256-QgJZKr5U0O6Oi8DlHKLCZDoGbM07ywva288jlvtShVk=";
+
+  nativeCheckInputs = [
+    openssh
+    writableTmpDirAsHomeHook
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Modern, memory-safe SSH server written in Rust";
+    homepage = "https://github.com/djc/oxish";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ chillcicada ];
+  };
+})
