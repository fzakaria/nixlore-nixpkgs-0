From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.typer: disable path-sensitive test
Date: Sun, 18 Oct 2026 22:58:32 +0000
Message-ID: <575776.patch.30262f24afef@nixpkgs.nixlore.dev>
In-Reply-To: <575776@nixpkgs.nixlore.dev>
References: <575776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575776/commits/30262f24afef268025bc0fa9724e77cd26cd64f1
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/typer/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/typer/default.nix b/pkgs/development/python-modules/typer/default.nix
index cc8c577597c0..48619931b9c9 100644
--- a/pkgs/development/python-modules/typer/default.nix
+++ b/pkgs/development/python-modules/typer/default.nix
@@ -70,6 +70,10 @@ buildPythonPackage rec {
     export PYTHONPATH="$PWD:$PYTHONPATH"
   '';
 
+  # Long Nix build paths can make Rich wrap the filename in the error message.
+  # https://github.com/fastapi/typer/discussions/1984
+  disabledTests = [ "test_file_error" ];
+
   pythonImportsCheck = [ "typer" ];
 
   meta = {
