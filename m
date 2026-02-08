From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] beets-minimal: fix build by using pyrate-limiter_2
Date: Sun, 08 Feb 2026 08:56:24 +0000
Message-ID: <488255.patch.4cf7242fe8e8@nixpkgs.nixlore.dev>
In-Reply-To: <488255@nixpkgs.nixlore.dev>
References: <488255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488255/commits/4cf7242fe8e8f8dd277eb08113266299df8573c5
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beets-minimal/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/be/beets-minimal/package.nix b/pkgs/by-name/be/beets-minimal/package.nix
index de0125445743..d9813fb415d4 100644
--- a/pkgs/by-name/be/beets-minimal/package.nix
+++ b/pkgs/by-name/be/beets-minimal/package.nix
@@ -2,4 +2,12 @@
   python3,
 }:
 
-python3.pkgs.toPythonApplication python3.pkgs.beets-minimal
+let
+  python = python3.override {
+    self = python3;
+    packageOverrides = self: super: {
+      pyrate-limiter = super.pyrate-limiter_2;
+    };
+  };
+in
+python.pkgs.toPythonApplication python.pkgs.beets-minimal
