From: "mana-byte" <manaikilaut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sbclPackages.prompter: init at 20260217-git
Date: Tue, 17 Feb 2026 11:38:36 +0000
Message-ID: <491363.patch.584bd0b4e645@nixpkgs.nixlore.dev>
In-Reply-To: <491363@nixpkgs.nixlore.dev>
References: <491363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491363/commits/584bd0b4e6455299e1887f1d6965842c10671c76
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/packages.nix | 23 ++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index 263465fe6537..90da07f60c9f 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -437,6 +437,29 @@ let
         ];
       });
 
+      prompter = build-asdf-system {
+        pname = "prompter";
+        version = "20260217-git";
+        src = pkgs.fetchFromGitHub {
+          owner = "atlas-engineer";
+          repo = "prompter";
+          rev = "fb0302dd94c5be20674e07038419e27eac79f406";
+          sha256 = "sha256-eiUngOi5dwt6cve676kkYdB45GQzUD/NBz63EcLkqLA=";
+        };
+        lispLibs = with self; [
+          alexandria
+          calispel
+          cl-containers
+          closer-mop
+          lparallel
+          moptilities
+          nclasses
+          serapeum
+          str
+          trivial-package-local-nicknames
+        ];
+      };
+
       polyclot = build-asdf-system {
         pname = "polyclot";
         version = "trunk";
