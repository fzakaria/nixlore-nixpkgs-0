From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renode-bin: mark as broken
Date: Wed, 23 Sep 2026 12:58:12 +0000
Message-ID: <566183.patch.3feb3debab5e@nixpkgs.nixlore.dev>
In-Reply-To: <566183@nixpkgs.nixlore.dev>
References: <566183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566183/commits/3feb3debab5e1adcdbb0bbc978711ef6ca5f7a7a
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The overridden robotframework currently fails to build in
installCheckPhase.
---
 pkgs/by-name/re/renode-bin/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/re/renode-bin/package.nix b/pkgs/by-name/re/renode-bin/package.nix
index d8314e908541..41beb91ff384 100644
--- a/pkgs/by-name/re/renode-bin/package.nix
+++ b/pkgs/by-name/re/renode-bin/package.nix
@@ -107,5 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
       znaniye
     ];
     platforms = [ "x86_64-linux" ];
+    # custom robotframework fails to build
+    broken = true;
   };
 })
