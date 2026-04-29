From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nvidia_x11.persistenced: fix eval
Date: Wed, 29 Apr 2026 02:01:38 +0000
Message-ID: <514609.patch.030d223e7f65@nixpkgs.nixlore.dev>
In-Reply-To: <514609@nixpkgs.nixlore.dev>
References: <514609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514609/commits/030d223e7f652e6db2c777eb6ef0cd4b2008c8f3
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken in f62660141cd5aa5f574f379445d37829ad11ef87.
---
 pkgs/os-specific/linux/nvidia-x11/persistenced.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
index cf9a8f0f404b..96cb8b08e1cc 100644
--- a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation {
     stdenv.cc.cc.lib
   ];
 
-  makeFlags = nvidia_x11.makeFlags ++ [ "DATE=true" ];
+  makeFlags = nvidia_x11.passthru.mod.makeFlags ++ [ "DATE=true" ];
 
   installFlags = [ "PREFIX=$(out)" ];
 
