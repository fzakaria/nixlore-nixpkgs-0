From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.tracerite: fix license
Date: Tue, 24 Feb 2026 20:59:33 +0000
Message-ID: <493785.patch.6e178d4b2a76@nixpkgs.nixlore.dev>
In-Reply-To: <493785@nixpkgs.nixlore.dev>
References: <493785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493785/commits/6e178d4b2a76237c3217d0a8dc3b7f9b2e04422b
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sanic-org/tracerite/issues/13
---
 pkgs/development/python-modules/tracerite/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tracerite/default.nix b/pkgs/development/python-modules/tracerite/default.nix
index b73b608b391e..cef7d5ce190d 100644
--- a/pkgs/development/python-modules/tracerite/default.nix
+++ b/pkgs/development/python-modules/tracerite/default.nix
@@ -43,7 +43,12 @@ buildPythonPackage rec {
     description = "Tracebacks for Humans in Jupyter notebooks";
     homepage = "https://github.com/sanic-org/tracerite";
     changelog = "https://github.com/sanic-org/tracerite/releases/tag/${src.tag}";
-    license = lib.licenses.unlicense;
+    # See https://github.com/sanic-org/tracerite/issues/13
+    license = with lib.licenses; [
+      mit
+      publicDomain
+      unlicense
+    ];
     maintainers = with lib.maintainers; [ p0lyw0lf ];
   };
 }
