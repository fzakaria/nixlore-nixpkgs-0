From: "er0k" <er0k@er0k.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] aws-vault: disable cgo
Date: Wed, 22 Oct 2025 23:03:00 +0000
Message-ID: <454705.patch.b531698d03a3@nixpkgs.nixlore.dev>
In-Reply-To: <454705@nixpkgs.nixlore.dev>
References: <454705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454705/commits/b531698d03a340441f2229fab95ba850045256a8
X-GitHub-Login: er0k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-vault/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/aw/aws-vault/package.nix b/pkgs/by-name/aw/aws-vault/package.nix
index 1b8f289f9c3e..f571c25b9782 100644
--- a/pkgs/by-name/aw/aws-vault/package.nix
+++ b/pkgs/by-name/aw/aws-vault/package.nix
@@ -26,6 +26,8 @@ buildGoModule rec {
     makeWrapper
   ];
 
+  env.CGO_ENABLED = "0";
+
   postInstall = ''
     # make xdg-open overrideable at runtime
     # aws-vault uses https://github.com/skratchdot/open-golang/blob/master/open/open.go to open links
