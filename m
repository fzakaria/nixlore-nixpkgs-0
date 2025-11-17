From: "Johan Thomsen" <write@ownrisk.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kubernetes: fix test eval
Date: Mon, 17 Nov 2025 12:05:05 +0000
Message-ID: <462558.patch.8bf8883f3e6d@nixpkgs.nixlore.dev>
In-Reply-To: <462558@nixpkgs.nixlore.dev>
References: <462558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462558/commits/8bf8883f3e6d1dbef2c0ce36cecafb81623c540d
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kubernetes/base.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/kubernetes/base.nix b/nixos/tests/kubernetes/base.nix
index 8a6756b8f9e5..4665428a4027 100644
--- a/nixos/tests/kubernetes/base.nix
+++ b/nixos/tests/kubernetes/base.nix
@@ -18,7 +18,7 @@ let
     }:
     let
       masterName = head (
-        filter (machineName: lib.elem "master" machines.${machineName}.roles) (attrNames machines)
+        filter (machineName: elem "master" machines.${machineName}.roles) (attrNames machines)
       );
       master = machines.${masterName};
       extraHosts = ''
