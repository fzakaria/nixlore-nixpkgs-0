From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mistral-vibe: pin textual to 8.2.4
Date: Sat, 02 May 2026 20:20:25 +0000
Message-ID: <515957.patch.005c01b6a04d@nixpkgs.nixlore.dev>
In-Reply-To: <515957@nixpkgs.nixlore.dev>
References: <515957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515957/commits/005c01b6a04d23d4014443bd040a1e711b745ff9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mistral-vibe/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index adbeb158d070..0552f7cc8946 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -22,6 +22,15 @@ let
           hash = "sha256-1KVy9s+zjlB4w7E45PMCWRxPus24bgBmmM3k2R9d+Jg=";
         };
       });
+      # 112/2907 tests fail with textual 8.2.5:
+      # textual.app.InvalidThemeError: Theme 'textual-ansi' has not been registered.
+      textual = prev.textual.overridePythonAttrs (old: rec {
+        version = "8.2.4";
+        src = old.src.override {
+          tag = "v${version}";
+          hash = "sha256-827cm9pcj1o1FYeaoWKCJ6dEyXeDop4kYd205cySTfg=";
+        };
+      });
     };
   };
   python3Packages = python.pkgs;
