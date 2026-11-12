From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] barman: fix build with uv-build 0.13
Date: Thu, 12 Nov 2026 00:47:34 +0000
Message-ID: <586978.patch.6fd6e56799cd@nixpkgs.nixlore.dev>
In-Reply-To: <586978@nixpkgs.nixlore.dev>
References: <586978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586978/commits/6fd6e56799cdd94dab9b36e2c2970888000bb058
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cause: the package pins its build backend to a uv_build range that excludes the 0.13 series now in nixpkgs (uv_build<0.13), so the build fails the build-system dependency check.

Fix: drop the upper bound in `pyproject.toml`.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/ba/barman/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ba/barman/package.nix b/pkgs/by-name/ba/barman/package.nix
index 9f177a51f304..d66f4b413cab 100644
--- a/pkgs/by-name/ba/barman/package.nix
+++ b/pkgs/by-name/ba/barman/package.nix
@@ -29,6 +29,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   postPatch = ''
     substituteInPlace src/barman/encryption.py \
       --replace-fail '"file"' '"${lib.getExe file}"'
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.11.17,<0.13' 'uv_build>=0.11.17'
   '';
 
   build-system = with python3Packages; [
