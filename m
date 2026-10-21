From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailman: fix build
Date: Wed, 21 Oct 2026 14:21:18 +0000
Message-ID: <576861.patch.b6bf25fdbb8c@nixpkgs.nixlore.dev>
In-Reply-To: <576861@nixpkgs.nixlore.dev>
References: <576861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576861/commits/b6bf25fdbb8cf3e53c2a1a895d509007daf9aa89
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/mailman/web.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/mail/mailman/web.nix b/pkgs/servers/mail/mailman/web.nix
index 97a09edd2e23..5a28fb793d83 100644
--- a/pkgs/servers/mail/mailman/web.nix
+++ b/pkgs/servers/mail/mailman/web.nix
@@ -50,7 +50,10 @@ buildPythonPackage (finalAttrs: {
   doCheck = false;
 
   makeWrapperArgs = [
-    "--suffix PATH : ${lib.makeBinPath [ sassc ]}"
+    "--suffix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ sassc ])
   ];
 
   passthru.tests = { inherit (nixosTests) mailman; };
