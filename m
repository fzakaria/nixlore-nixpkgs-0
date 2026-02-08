From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] beets: fix build by using pyrate-limiter_2
Date: Sun, 08 Feb 2026 08:56:25 +0000
Message-ID: <488255.patch.dc1db25c9141@nixpkgs.nixlore.dev>
In-Reply-To: <488255@nixpkgs.nixlore.dev>
References: <488255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488255/commits/dc1db25c9141023b49fbbc117784addf6b967b83
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beets/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/be/beets/package.nix b/pkgs/by-name/be/beets/package.nix
index 0d8837e0c0d8..f6f9997bb50f 100644
--- a/pkgs/by-name/be/beets/package.nix
+++ b/pkgs/by-name/be/beets/package.nix
@@ -2,4 +2,12 @@
   python3,
 }:
 
-python3.pkgs.toPythonApplication python3.pkgs.beets
+let
+  python = python3.override {
+    self = python3;
+    packageOverrides = self: super: {
+      pyrate-limiter = super.pyrate-limiter_2;
+    };
+  };
+in
+python.pkgs.toPythonApplication python.pkgs.beets
