From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/31] electron_bin: enable strictDeps, __structuredAttrs
Date: Wed, 06 May 2026 10:42:31 +0000
Message-ID: <517263.patch.c4474a4d3b8e@nixpkgs.nixlore.dev>
In-Reply-To: <517263@nixpkgs.nixlore.dev>
References: <517263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517263/commits/c4474a4d3b8eb58cbcf1e681e6547eb8383af6e9
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/electron/binary/generic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix
index c33050f281e0..b864acdbba0f 100644
--- a/pkgs/development/tools/electron/binary/generic.nix
+++ b/pkgs/development/tools/electron/binary/generic.nix
@@ -187,6 +187,9 @@ let
     '';
 
     passthru.dist = finalAttrs.finalPackage + "/libexec/electron";
+
+    __structuredAttrs = true;
+    strictDeps = true;
   };
 
   darwin = finalAttrs: {
