From: "Benjamin Lemouzy" <blemouzy.ml@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] envoluntary: init at 0.1.4
Date: Tue, 10 Feb 2026 19:21:47 +0000
Message-ID: <489171.patch.616451475b54@nixpkgs.nixlore.dev>
In-Reply-To: <489171@nixpkgs.nixlore.dev>
References: <489171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489171/commits/616451475b543517013990e0baad5d5bbcaa5003
X-GitHub-Login: blemouzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envoluntary/package.nix | 37 +++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/en/envoluntary/package.nix

diff --git a/pkgs/by-name/en/envoluntary/package.nix b/pkgs/by-name/en/envoluntary/package.nix
new file mode 100644
index 000000000000..5ef678bcf0e1
--- /dev/null
+++ b/pkgs/by-name/en/envoluntary/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  bash,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "envoluntary";
+  version = "0.1.4";
+
+  src = fetchFromGitHub {
+    owner = "dfrankland";
+    repo = "envoluntary";
+    tag = "envoluntary-v${version}";
+    hash = "sha256-ccMXrR7PnV3aCehJtsJyXx5ZiCz/KrHkKDLQSV3sMYU=";
+  };
+
+  cargoHash = "sha256-AXWOU8UduQZxZWcTaOyxilbdz4BMnZlrJEFTUakFa4w=";
+
+  preCheck = ''
+    export NIX_BIN_BASH="${bash}/bin/bash"
+  '';
+
+  meta = {
+    description = "Automatic Nix development environments for your shell";
+    longDescription = ''
+      Envoluntary seamlessly loads and unloads Nix development environments based on directory
+      patterns, eliminating the need for per-project .envrc / flake.nix files while giving you
+      centralized control over your development tooling.
+    '';
+    homepage = "https://github.com/dfrankland/envoluntary";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ blemouzy ];
+    mainProgram = "envoluntary";
+  };
+}
