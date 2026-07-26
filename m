From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.rstanarm: reduce log size by disabling warning spam
Date: Sun, 26 Jul 2026 14:04:53 +0000
Message-ID: <545957.patch.614b2b8c2b20@nixpkgs.nixlore.dev>
In-Reply-To: <545957@nixpkgs.nixlore.dev>
References: <545957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545957/commits/614b2b8c2b20c3562d0150d50e7792a3fbe563a8
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 4000da75349b..6943574f0e23 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2792,6 +2792,13 @@ let
       };
     });
 
+    rstanarm = old.rstanarm.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        # needed to avoid "log limit exceeded" on Hydra
+        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE + " -Wno-ignored-attributes";
+      };
+    });
+
     rvisidata = old.rvisidata.overrideAttrs (attrs: {
       postPatch = ''
         substituteInPlace R/main.r --replace-fail \
