From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastapi-versionizer: disable openapi schema tests
Date: Sun, 24 May 2026 02:55:16 +0000
Message-ID: <523522.patch.ff2a0b0c5e4b@nixpkgs.nixlore.dev>
In-Reply-To: <523522@nixpkgs.nixlore.dev>
References: <523522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523522/commits/ff2a0b0c5e4be99a11120fb6fe52197731e9e1cb
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fastapi-versionizer/default.nix          | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/fastapi-versionizer/default.nix b/pkgs/development/python-modules/fastapi-versionizer/default.nix
index b04648edd38b..0588b74ddcce 100644
--- a/pkgs/development/python-modules/fastapi-versionizer/default.nix
+++ b/pkgs/development/python-modules/fastapi-versionizer/default.nix
@@ -44,6 +44,12 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
+  disabledTestPaths = [
+    # openapi schema expectations drift with newer fastapi/pydantic
+    "tests/test_simple.py"
+    "tests/test_with_root_path.py"
+  ];
+
   meta = {
     changelog = "https://github.com/alexschimpf/fastapi-versionizer/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "API versionizer for FastAPI web applications";
