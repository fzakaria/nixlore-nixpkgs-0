From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mcdreforged: fix build with ruamel-yaml 0.19
Date: Tue, 05 May 2026 11:42:09 +0000
Message-ID: <516828.patch.0d9d17b8c8fe@nixpkgs.nixlore.dev>
In-Reply-To: <516828@nixpkgs.nixlore.dev>
References: <516828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516828/commits/0d9d17b8c8feb957a4f97b84a37f8a1c0864af31
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mcdreforged/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/mcdreforged/default.nix b/pkgs/development/python-modules/mcdreforged/default.nix
index 30991c13c275..9683e2e94e0b 100644
--- a/pkgs/development/python-modules/mcdreforged/default.nix
+++ b/pkgs/development/python-modules/mcdreforged/default.nix
@@ -47,6 +47,8 @@ buildPythonPackage rec {
     pathspec
   ];
 
+  pythonRelaxDeps = [ "ruamel.yaml" ];
+
   nativeCheckInputs = [
     pytestCheckHook
     versionCheckHook
