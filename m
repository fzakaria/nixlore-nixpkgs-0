From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/43] inochi2d: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:23 +0000
Message-ID: <579597.patch.b8d98270776d@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/b8d98270776de0f32a03b30ce2f1f2f8bcee7f29
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/applications/misc/inochi2d/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/inochi2d/generic.nix b/pkgs/applications/misc/inochi2d/generic.nix
index 7841debc7c9b..0b287a5ae6aa 100644
--- a/pkgs/applications/misc/inochi2d/generic.nix
+++ b/pkgs/applications/misc/inochi2d/generic.nix
@@ -118,6 +118,7 @@ buildDubPackage (
 
       mkdir -p $out/share/${pname}
       cp -r out/* $out/share/${pname}
+      install -Dm644 build-aux/linux/${pname}.appdata.xml -t $out/share/metainfo
 
       runHook postInstall
     '';
