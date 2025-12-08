From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ownserver: init at 0.7.1
Date: Mon, 08 Dec 2025 23:03:35 +0000
Message-ID: <469114.patch.0ae2b458bc5d@nixpkgs.nixlore.dev>
In-Reply-To: <469114@nixpkgs.nixlore.dev>
References: <469114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469114/commits/0ae2b458bc5d68b2055ea635d8d87ffdc93a3c58
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/ownserver/package.nix | 41 +++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ow/ownserver/package.nix

diff --git a/pkgs/by-name/ow/ownserver/package.nix b/pkgs/by-name/ow/ownserver/package.nix
new file mode 100644
index 000000000000..712076924a4a
--- /dev/null
+++ b/pkgs/by-name/ow/ownserver/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ownserver";
+  version = "0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "Kumassy";
+    repo = "ownserver";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bseDssSMerBlzlCvL3rD3X6ku5qDRYvI1wxq2W7As5k=";
+  };
+
+  cargoHash = "sha256-SJm66CDrg6ZpIeKx27AnZAVs/Z25E/KmHYuZ9G4UwHQ=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Expose your local game server to the Internet";
+    homepage = "https://github.com/Kumassy/ownserver";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jaredmontoya ];
+    mainProgram = "ownserver";
+  };
+})
