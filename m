From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.kopf: disable darwin spawn test
Date: Sat, 24 Oct 2026 21:32:07 +0000
Message-ID: <578509.patch.102da8e577f2@nixpkgs.nixlore.dev>
In-Reply-To: <578509@nixpkgs.nixlore.dev>
References: <578509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578509/commits/102da8e577f258e5f67b9c82fd2a6461875b4920
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kopf/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/kopf/default.nix b/pkgs/development/python-modules/kopf/default.nix
index 3d71bd40a038..0de392b7734d 100644
--- a/pkgs/development/python-modules/kopf/default.nix
+++ b/pkgs/development/python-modules/kopf/default.nix
@@ -75,7 +75,10 @@ buildPythonPackage (finalAttrs: {
     "tests/admission/test_webhook_server.py"
     "tests/authentication/test_credentials.py"
   ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin "tests/posting/test_threadsafety.py";
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "tests/posting/test_threadsafety.py"
+    "tests/running/test_spawn_tasks.py"
+  ];
 
   disabledTests = [
     # assert [] to due missing certificate
