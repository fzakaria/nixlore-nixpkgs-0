From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lib/eval-config: nixpkgs.pkgs = mkDefault Do what the comment says
Date: Mon, 08 Jun 2026 02:24:35 +0000
Message-ID: <529358.patch.a8692037fb06@nixpkgs.nixlore.dev>
In-Reply-To: <529358@nixpkgs.nixlore.dev>
References: <529358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529358/commits/a8692037fb0634a3bccb978de9be187f036cbedb
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/eval-config.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
index 4c7b0ba9ed1d..bfc31b51f08a 100644
--- a/nixos/lib/eval-config.nix
+++ b/nixos/lib/eval-config.nix
@@ -55,8 +55,7 @@ let
         nixpkgs.system = lib.mkDefault system;
       })
       ++ (optional (pkgs != null) {
-        # This should be default priority, so it conflicts with any user-defined pkgs.
-        nixpkgs.pkgs = pkgs;
+        nixpkgs.pkgs = lib.mkDefault pkgs;
       })
     );
   };
