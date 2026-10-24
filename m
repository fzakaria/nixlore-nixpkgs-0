From: "nuclearcanopy" <git_l7a153rj3z@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] semgrep: set meta.mainProgram
Date: Sat, 24 Oct 2026 22:31:59 +0000
Message-ID: <578547.patch.47bc0c15897c@nixpkgs.nixlore.dev>
In-Reply-To: <578547@nixpkgs.nixlore.dev>
References: <578547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578547/commits/47bc0c15897c63ae8ad9e308f1823d1fcad1e3b0
X-GitHub-Login: nuclearcanopy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getExe on the semgrep package currently warns because meta.mainProgram is
unset; the cli entry point installed by semgrep/cli/pyproject.toml is named
semgrep, matching the package name.
---
 pkgs/development/python-modules/semgrep/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/semgrep/default.nix b/pkgs/development/python-modules/semgrep/default.nix
index 41016e17ff78..c3a07f8ed4c0 100644
--- a/pkgs/development/python-modules/semgrep/default.nix
+++ b/pkgs/development/python-modules/semgrep/default.nix
@@ -206,5 +206,6 @@ buildPythonPackage (finalAttrs: {
   meta = common.meta // {
     description = common.meta.description + " - cli";
     inherit (semgrep-core.meta) platforms;
+    mainProgram = "semgrep";
   };
 })
