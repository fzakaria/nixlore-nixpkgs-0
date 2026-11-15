From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] inventree: fix django-fsm-2 4.3.0 compatibility
Date: Sun, 15 Nov 2026 01:09:35 +0000
Message-ID: <588416.patch.213607d4e600@nixpkgs.nixlore.dev>
In-Reply-To: <588416@nixpkgs.nixlore.dev>
References: <588416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588416/commits/213607d4e600de5ff0571a2318548fe5a31c2da0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inventree/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/in/inventree/package.nix b/pkgs/by-name/in/inventree/package.nix
index 800ade22da88..e6f18d404646 100644
--- a/pkgs/by-name/in/inventree/package.nix
+++ b/pkgs/by-name/in/inventree/package.nix
@@ -92,6 +92,15 @@ python3Packages.buildPythonApplication rec {
     })
   ];
 
+  # django-fsm-2 4.3.0 dropped the `transition` argument from `State.get_state()`
+  # https://github.com/django-commons/django-fsm-2/pull/136
+  postPatch = ''
+    substituteInPlace src/backend/InvenTree/generic/states/transition.py \
+      --replace-fail \
+        "def get_state(self, model, transition, result," \
+        "def get_state(self, model, result,"
+  '';
+
   dependencies =
     with python3Packages;
     [
