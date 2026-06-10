From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s-tui: migrate to pyproject
Date: Wed, 10 Jun 2026 14:48:58 +0000
Message-ID: <530392.patch.5e93964aaa2d@nixpkgs.nixlore.dev>
In-Reply-To: <530392@nixpkgs.nixlore.dev>
References: <530392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530392/commits/5e93964aaa2da940185ff6336d514f970ca8bcfc
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s-/s-tui/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/s-/s-tui/package.nix b/pkgs/by-name/s-/s-tui/package.nix
index ce24b0863ecb..e2e601a313f0 100644
--- a/pkgs/by-name/s-/s-tui/package.nix
+++ b/pkgs/by-name/s-/s-tui/package.nix
@@ -12,7 +12,9 @@
 python3Packages.buildPythonPackage (finalAttrs: {
   pname = "s-tui";
   version = "1.3.0";
-  format = "setuptools";
+  pyproject = true;
+
+  build-system = with python3Packages; [ setuptools ];
 
   src = fetchFromGitHub {
     owner = "amanusk";
@@ -21,7 +23,7 @@ python3Packages.buildPythonPackage (finalAttrs: {
     hash = "sha256-B5KQz+/RG+IROJah0jq+2e94DtnILwY2aH9qulWzHns=";
   };
 
-  propagatedBuildInputs = [
+  dependencies = [
     python3Packages.urwid
     python3Packages.psutil
     stress
