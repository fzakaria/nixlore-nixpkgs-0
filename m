From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freebsd.localedef: mark building on Linux
Date: Fri, 02 Oct 2026 15:49:49 +0000
Message-ID: <569487.patch.c9a639ce1174@nixpkgs.nixlore.dev>
In-Reply-To: <569487@nixpkgs.nixlore.dev>
References: <569487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569487/commits/c9a639ce1174f4a74dce9426148344ec0760ae7c
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is necessary to build the cross bootstrap tarballs,
and already works
---
 pkgs/os-specific/bsd/freebsd/pkgs/localedef.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/localedef.nix b/pkgs/os-specific/bsd/freebsd/pkgs/localedef.nix
index 9de0f0d01c6f..5185a89bf46c 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/localedef.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/localedef.nix
@@ -34,4 +34,6 @@ mkDerivation {
   '';
 
   MK_TESTS = "no";
+
+  meta.platforms = lib.platforms.unix;
 }
