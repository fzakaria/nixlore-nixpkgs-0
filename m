From: "Adrien Langou" <adrien.langou@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solhint: init at 6.0.0
Date: Sun, 20 Jul 2025 12:04:19 +0000
Message-ID: <426905.patch.7486ea0da1f1@nixpkgs.nixlore.dev>
In-Reply-To: <426905@nixpkgs.nixlore.dev>
References: <426905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426905/commits/7486ea0da1f1c8f205631fcaed080f7fa15fab4c
X-GitHub-Login: Rookeur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solhint/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/so/solhint/package.nix

diff --git a/pkgs/by-name/so/solhint/package.nix b/pkgs/by-name/so/solhint/package.nix
new file mode 100644
index 000000000000..d394c694e779
--- /dev/null
+++ b/pkgs/by-name/so/solhint/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "solhint";
+  version = "6.0.0";
+
+  src = fetchFromGitHub {
+    owner = "protofire";
+    repo = "solhint";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4AtEBmioWVJBPq/6KLUYYV0vaMOIVRUiFUkhkqTwF1o=";
+  };
+
+  npmDepsHash = "sha256-kLqZNxV4JP3zSpiF5S9TVOKPC1TWSGZPrJcwriY/Th0=";
+
+  npmBuildScript = "prepublishOnly";
+
+  meta = {
+    description = "Linter for solidity code";
+    homepage = "https://github.com/protofire/solhint";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ rookeur ];
+    mainProgram = "solhint";
+  };
+})
