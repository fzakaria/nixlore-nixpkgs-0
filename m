From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immichframe: add version attribute
Date: Thu, 09 Jul 2026 19:51:57 +0000
Message-ID: <540097.patch.97168920d8f8@nixpkgs.nixlore.dev>
In-Reply-To: <540097@nixpkgs.nixlore.dev>
References: <540097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540097/commits/97168920d8f83ee054e7352db644273e18cba3e5
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to get the nixpkgs update bot working with this package. If
anyone knows a better way to test this other than pushing this and
praying, please let me know.

From
<https://nixpkgs-update-logs.nix-community.org/immichframe/2026-07-05.log>:

> Running nixpkgs-update (https://nix-community.org/update-bot/) with UPDATE_INFO: immichframe 0 -> 1
> attrpath: immichframe
> Checking auto update branch...
> The derivation has no 'version' attribute, so do not know how to figure out the version while doing an updateScript update
---
 pkgs/by-name/im/immichframe/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/im/immichframe/package.nix b/pkgs/by-name/im/immichframe/package.nix
index 85e12a626778..18b4b2902999 100644
--- a/pkgs/by-name/im/immichframe/package.nix
+++ b/pkgs/by-name/im/immichframe/package.nix
@@ -50,6 +50,9 @@ let
 in
 writeShellApplication {
   name = "ImmichFrame";
+  derivationArgs = {
+    inherit version;
+  };
 
   text = ''
     cd ${frontend}
