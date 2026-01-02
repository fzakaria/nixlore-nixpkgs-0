From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopeed: fix libgopeed
Date: Fri, 02 Jan 2026 23:35:58 +0000
Message-ID: <476420.patch.d6e2f76cc060@nixpkgs.nixlore.dev>
In-Reply-To: <476420@nixpkgs.nixlore.dev>
References: <476420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476420/commits/d6e2f76cc0601879d867f847658b67a1e6ccd324
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopeed/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/go/gopeed/package.nix b/pkgs/by-name/go/gopeed/package.nix
index 9ebd3485003d..ba4625382139 100644
--- a/pkgs/by-name/go/gopeed/package.nix
+++ b/pkgs/by-name/go/gopeed/package.nix
@@ -31,6 +31,13 @@ let
 
     vendorHash = "sha256-rIj4T+NEqWla6/+ofosTwagL4/VMovDp1NEYMuzbOrQ=";
 
+    # Fix C23 compat
+    preBuild = ''
+      chmod +w vendor/github.com/anacrolix/go-libutp/utp_types.h
+      substituteInPlace vendor/github.com/anacrolix/go-libutp/utp_types.h \
+        --replace-fail "typedef uint8 bool;" ""
+    '';
+
     buildPhase = ''
       runHook preBuild
 
