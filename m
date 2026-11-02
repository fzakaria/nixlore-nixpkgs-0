From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pytest-recording: use substituteInPlace over sed
Date: Mon, 02 Nov 2026 00:13:19 +0000
Message-ID: <582020.patch.266fc5a531eb@nixpkgs.nixlore.dev>
In-Reply-To: <582020@nixpkgs.nixlore.dev>
References: <582020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582020/commits/266fc5a531eb54c484aebc4b15bd92f48ebddace
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apscheduler/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/apscheduler/default.nix b/pkgs/development/python-modules/apscheduler/default.nix
index 44da12316b1c..2edee08e2b08 100644
--- a/pkgs/development/python-modules/apscheduler/default.nix
+++ b/pkgs/development/python-modules/apscheduler/default.nix
@@ -34,7 +34,8 @@ buildPythonPackage rec {
   ];
 
   postPatch = ''
-    sed -i "/addopts/d" pyproject.toml
+    substituteInPlace pyproject.toml \
+      --replace-fail 'addopts = "-rsx --tb=short"' ""
   '';
 
   build-system = [
