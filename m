From: "Sachin Sankar" <mail.sachinsankar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] localsend-cli: init at 1.19.0
Date: Sat, 28 Nov 2026 21:53:57 +0000
Message-ID: <594735.patch.10447e50cf28@nixpkgs.nixlore.dev>
In-Reply-To: <594735@nixpkgs.nixlore.dev>
References: <594735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594735/commits/10447e50cf28058d0ac543341bf341edf9badfec
X-GitHub-Login: sachin-sankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/localsend-cli/package.nix | 34 +++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/lo/localsend-cli/package.nix

diff --git a/pkgs/by-name/lo/localsend-cli/package.nix b/pkgs/by-name/lo/localsend-cli/package.nix
new file mode 100644
index 000000000000..41b5f7a47a31
--- /dev/null
+++ b/pkgs/by-name/lo/localsend-cli/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "localsend-cli";
+  version = "1.19.0";
+
+  src = fetchFromGitHub {
+    owner = "localsend";
+    repo = "localsend";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9HDKDdYhiDow71C3xlgkBNnTFKM18QoTa3YADh6Dz88=";
+  };
+
+  cargoHash = "sha256-Wkkn+gpYcvmYTVejwuq9PfVsfFm3IwwZQpRUuC7Ir8M=";
+
+  buildAndTestSubdir = "cli";
+
+  meta = {
+    description = "Open source cross-platform alternative to AirDrop, CLI version.";
+    homepage = "https://localsend.org/";
+    donationPage = "https://localsend.org/donate";
+    downloadPage = "https://github.com/localsend/localsend/releases";
+    changelog = "https://github.com/localsend/localsend/blob/HEAD/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    mainProgram = "localsend-cli";
+    maintainers = with lib.maintainers; [
+      sachin-sankar
+    ];
+  };
+})
