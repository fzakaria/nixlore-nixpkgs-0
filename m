From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] python3Packages.pytest-recording: use substituteInPlace over sed
Date: Thu, 29 Oct 2026 06:09:09 +0000
Message-ID: <580394.patch.266fc5a531eb@nixpkgs.nixlore.dev>
In-Reply-To: <580394@nixpkgs.nixlore.dev>
References: <580394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580394/commits/266fc5a531eb54c484aebc4b15bd92f48ebddace
X-GitHub-Login: vcunat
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
