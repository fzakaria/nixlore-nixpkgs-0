From: "Kh05ifr4nD" <meandSSH0219@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] r2t: init at 0.3.0
Date: Thu, 13 Nov 2025 15:14:56 +0000
Message-ID: <461276.patch.8a75ddf91593@nixpkgs.nixlore.dev>
In-Reply-To: <461276@nixpkgs.nixlore.dev>
References: <461276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461276/commits/8a75ddf91593d11b1d7bcae418df113de8c81384
X-GitHub-Login: Kh05ifr4nD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/r2/r2t/package.nix | 42 +++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/r2/r2t/package.nix

diff --git a/pkgs/by-name/r2/r2t/package.nix b/pkgs/by-name/r2/r2t/package.nix
new file mode 100644
index 000000000000..c399a3bd40a9
--- /dev/null
+++ b/pkgs/by-name/r2/r2t/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  testers,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "r2t";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "T00fy";
+    repo = "r2t";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aA2TRYZBj+dpqxvWxek3qqhezFCFsYNDrqE0AGcypxA=";
+  };
+
+  cargoHash = "sha256-5Kq16XLyuNd7QaRdDj+rx9KxkVrYNp/itQvFxOpc2Ns=";
+
+  doCheck = false;
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "r2t --version";
+    };
+
+    updateScript = nix-update-script { };
+  };
+
+  meta = with lib; {
+    description = "Convert a repository into a single, well-structured text file for LLMs";
+    homepage = "https://github.com/T00fy/r2t";
+    changelog = "https://github.com/T00fy/r2t/releases/tag/v${version}";
+    license = licenses.mit;
+    mainProgram = "r2t";
+    maintainers = with maintainers; [ Kh05ifr4nD ];
+    platforms = platforms.unix ++ platforms.darwin;
+  };
+})
