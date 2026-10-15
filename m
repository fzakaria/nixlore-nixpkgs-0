From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] cosh: enable checks (but disable append_redirect_test + no_zombies)
Date: Thu, 15 Oct 2026 06:16:04 +0000
Message-ID: <574272.patch.e60286bccffa@nixpkgs.nixlore.dev>
In-Reply-To: <574272@nixpkgs.nixlore.dev>
References: <574272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574272/commits/e60286bccffadbd9c758d43b5ea0f698de436969
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosh/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/cosh/package.nix b/pkgs/by-name/co/cosh/package.nix
index fc726d188fef..7af8abcba2b3 100644
--- a/pkgs/by-name/co/cosh/package.nix
+++ b/pkgs/by-name/co/cosh/package.nix
@@ -59,10 +59,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     make all prefix="$out"
   '';
 
-  # Tests require:
-  # • /etc/resolv.conf (VM::new panics without)
-  # • PostgreSQL/MySQL services for some DB tests
-  doCheck = false;
+  doCheck = true;
+
+  checkFlags = [
+    "--skip=append_redirect_test"
+    "--skip=no_zombies"
+  ];
 
   postInstall = ''
     make install prefix="$out"
