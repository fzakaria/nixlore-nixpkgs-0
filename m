From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nim_lk: mark darwin as a badPlatform
Date: Sat, 25 Apr 2026 08:24:22 +0000
Message-ID: <513306.patch.71b20f83e4c9@nixpkgs.nixlore.dev>
In-Reply-To: <513306@nixpkgs.nixlore.dev>
References: <513306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513306/commits/71b20f83e4c95b028bfc10fce1d68986056a77c0
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is marked due to some unfixable darwin filesystem access issues,
see #308593 for more info. The next nim refractor will fix this issue as
it will be a full rewrite of the nim builder and nim_lk
---
 pkgs/by-name/ni/nim_lk/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ni/nim_lk/package.nix b/pkgs/by-name/ni/nim_lk/package.nix
index 99e921819f17..8d1ea992bc73 100644
--- a/pkgs/by-name/ni/nim_lk/package.nix
+++ b/pkgs/by-name/ni/nim_lk/package.nix
@@ -40,5 +40,6 @@ buildNimSbom (finalAttrs: {
     mainProgram = "nim_lk";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
+    badPlatforms = lib.platforms.darwin; # Unfixable issue, darwin locks file access, see #308593 for more info.
   };
 }) ./sbom.json
