From: "Willy Hille" <willy.hille@intenta.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apipkg: support pytest 9 (fix build)
Date: Fri, 08 May 2026 08:50:42 +0000
Message-ID: <517989.patch.56bddbdd28b9@nixpkgs.nixlore.dev>
In-Reply-To: <517989@nixpkgs.nixlore.dev>
References: <517989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517989/commits/56bddbdd28b95f6e72aa92c1490ce234ffd71d4b
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream fix is merged but unreleased. patch would not apply cleanly, so pull this single-line diff in
---
 pkgs/development/python-modules/apipkg/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/apipkg/default.nix b/pkgs/development/python-modules/apipkg/default.nix
index be010b2011cd..e00aa158a551 100644
--- a/pkgs/development/python-modules/apipkg/default.nix
+++ b/pkgs/development/python-modules/apipkg/default.nix
@@ -19,6 +19,12 @@ buildPythonPackage rec {
     hash = "sha256-ANLD7fUMKN3RmAVjVkcpwUH6U9ASalXdwKtPpoC8Urs=";
   };
 
+  # support pytest 9: https://github.com/pytest-dev/apipkg/pull/58
+  postPatch = ''
+    substituteInPlace conftest.py \
+      --replace-fail 'def pytest_report_header(startdir):' 'def pytest_report_header():'
+  '';
+
   build-system = [
     hatch-vcs
     hatchling
