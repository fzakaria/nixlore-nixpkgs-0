From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-shared-session-scope: disable on pytest-xdist >= 3.7.0
Date: Wed, 27 Aug 2025 17:21:36 +0000
Message-ID: <437587.patch.fb501e5a6402@nixpkgs.nixlore.dev>
In-Reply-To: <437587@nixpkgs.nixlore.dev>
References: <437587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437587/commits/fb501e5a6402c32ab255bf27dfc681aeacdfc235
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-shared-session-scope/default.nix      | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-shared-session-scope/default.nix b/pkgs/development/python-modules/pytest-shared-session-scope/default.nix
index 20ce15975c12..1ee91710887a 100644
--- a/pkgs/development/python-modules/pytest-shared-session-scope/default.nix
+++ b/pkgs/development/python-modules/pytest-shared-session-scope/default.nix
@@ -45,5 +45,7 @@ buildPythonPackage rec {
     homepage = "https://pypi.org/project/pytest-shared-session-scope/";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ];
+    # https://github.com/StefanBRas/pytest-shared-session-scope/issues/39
+    broken = lib.versionAtLeast pytest-xdist.version "3.7.0";
   };
 }
