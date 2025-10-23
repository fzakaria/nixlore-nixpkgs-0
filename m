From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] harlequin: fix eval when textual-textarea doesn't have pythonRelaxDeps
Date: Thu, 23 Oct 2025 21:03:42 +0000
Message-ID: <455024.patch.53c2ede33d81@nixpkgs.nixlore.dev>
In-Reply-To: <455024@nixpkgs.nixlore.dev>
References: <455024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455024/commits/53c2ede33d81afc18f538b125b130c40ea266f1c
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harlequin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index b12abb6b7a03..186fa4ae2c04 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -28,7 +28,7 @@ let
       });
 
       textual-textarea = super.textual-textarea.overridePythonAttrs (old: {
-        pythonRelaxDeps = old.pythonRelaxDeps ++ [ "textual" ];
+        pythonRelaxDeps = (old.pythonRelaxDeps or [ ]) ++ [ "textual" ];
       });
     };
   };
