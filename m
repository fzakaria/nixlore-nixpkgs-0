From: "kggx" <v36qpk0d@b-raum.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tmpo: init at 0.8.1
Date: Wed, 27 May 2026 09:19:59 +0000
Message-ID: <524750.patch.763f0d3175b3@nixpkgs.nixlore.dev>
In-Reply-To: <524750@nixpkgs.nixlore.dev>
References: <524750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524750/commits/763f0d3175b3c08bbbe0f6871b3cb75db4da9e41
X-GitHub-Login: kggx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmpo/package.nix | 35 ++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/tm/tmpo/package.nix

diff --git a/pkgs/by-name/tm/tmpo/package.nix b/pkgs/by-name/tm/tmpo/package.nix
new file mode 100644
index 000000000000..ca47d0858527
--- /dev/null
+++ b/pkgs/by-name/tm/tmpo/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  ...
+}:
+{
+  tmpo = buildGoModule rec {
+    pname = "tmpo";
+    version = "0.8.1";
+
+    src = fetchFromGitHub {
+      owner = "DylanDevelops";
+      repo = "tmpo";
+      rev = "v0.8.1";
+      hash = "sha256-dnHvkTFX6SAMnyLewgYDj3a4EwKAQp7B8j0Mxuyy37E=";
+    };
+    proxyVendor = true;
+    vendorHash = "sha256-mj9gRkFiNyQDlp8U9G27uRENvulmuZhnHuIDc3FESvA=";
+
+    checkFlags = [
+      "-skip=TestIsInGitRepo" # fetchFromGithub does not include a .git folder.
+    ];
+
+    meta = with lib; {
+      description = "A minimal CLI time tracker for developers.";
+      homepage = "https://github.com/DylanDevelops/tmpo?tab=readme-ov-file";
+      license = licenses.mit;
+      mainProgram = "tmpo";
+      platforms = platforms.linux;
+      maintainers = with maintainers; [ kggx ];
+    };
+  };
+
+}
