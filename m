From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dpcontracts: fix tests in Python 3.14
Date: Sun, 12 Jul 2026 11:10:43 +0000
Message-ID: <541014.patch.db6a1831ae59@nixpkgs.nixlore.dev>
In-Reply-To: <541014@nixpkgs.nixlore.dev>
References: <541014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541014/commits/db6a1831ae59bc73ca837c7dc3bd8317019f7aee
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Python 3.14, asyncio.get_event_loop().run_until_complete() fails when
no event loop exists. Switching to asyncio.run() fixes this issue.
---
 pkgs/development/python-modules/dpcontracts/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dpcontracts/default.nix b/pkgs/development/python-modules/dpcontracts/default.nix
index 15bf0d2fee3f..28c224cb2671 100644
--- a/pkgs/development/python-modules/dpcontracts/default.nix
+++ b/pkgs/development/python-modules/dpcontracts/default.nix
@@ -25,7 +25,8 @@ buildPythonPackage {
     substituteInPlace README.rst \
       --replace-fail " PreconditionError" " dpcontracts.PreconditionError" \
       --replace-fail " PostconditionError" " dpcontracts.PostconditionError" \
-      --replace-fail ">>> class Counter:" $'>>> from dpcontracts import preserve\n    >>> class Counter:'
+      --replace-fail ">>> class Counter:" $'>>> from dpcontracts import preserve\n    >>> class Counter:' \
+      --replace-fail "asyncio.get_event_loop().run_until_complete(" "asyncio.run("
   '';
 
   build-system = [
