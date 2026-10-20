From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/26] rPackages.s2: fix build
Date: Tue, 20 Oct 2026 12:02:46 +0000
Message-ID: <576371.patch.424d5751f564@nixpkgs.nixlore.dev>
In-Reply-To: <576371@nixpkgs.nixlore.dev>
References: <576371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576371/commits/424d5751f564425cf95e8e611e071eb1ec6f182b
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index ae5c98ed2546..7e7e1167e1ae 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2884,9 +2884,14 @@ let
     });
 
     s2 = old.s2.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        S2_FORCE_BUNDLED_ABSEIL = "false";
+      };
       preConfigure = ''
         substituteInPlace "configure" \
           --replace-fail "absl_s2" "absl_flags absl_check"
+        substituteInPlace src/Makevars.in \
+          --replace-fail CXX17 CXX20
       '';
     });
 
