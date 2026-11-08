From: "ThePhoenix" <ThePhoenix@output.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.effect: fix tests with newer testtools
Date: Sun, 08 Nov 2026 02:51:13 +0000
Message-ID: <584808.patch.81d856b432c4@nixpkgs.nixlore.dev>
In-Reply-To: <584808@nixpkgs.nixlore.dev>
References: <584808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584808/commits/81d856b432c416b74357a735ce2d1aa6bc4a89fd
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/effect/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/effect/default.nix b/pkgs/development/python-modules/effect/default.nix
index 4ff8772c1516..66c84ffb17be 100644
--- a/pkgs/development/python-modules/effect/default.nix
+++ b/pkgs/development/python-modules/effect/default.nix
@@ -20,7 +20,9 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace effect/test_do.py \
-      --replace "py.test" "pytest"
+      --replace-fail "py.test" "pytest"
+    substituteInPlace effect/test_base.py \
+      --replace-fail "assertEquals" "assertEqual"
   '';
 
   propagatedBuildInputs = [
