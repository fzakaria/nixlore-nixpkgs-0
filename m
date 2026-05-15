From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spades: fix build with gcc 15
Date: Fri, 15 May 2026 18:11:56 +0000
Message-ID: <520341.rc3250070728@nixpkgs.nixlore.dev>
In-Reply-To: <520341.rc3250049421@nixpkgs.nixlore.dev>
References: <520341@nixpkgs.nixlore.dev> <520341.rc3250049421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520341#discussion_r3250070728
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spades/package.nix b/pkgs/by-name/sp/spades/package.nix

GitHub isn't rendering the suggestion properly, here's the actual diff:
```diff
diff --git a/pkgs/by-name/sp/spades/package.nix b/pkgs/by-name/sp/spades/package.nix
index c79115d4ad49..3e48963fcc00 100644
--- a/pkgs/by-name/sp/spades/package.nix
+++ b/pkgs/by-name/sp/spades/package.nix
@@ -25,8 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Add missing <cstdint> for uint{8,64}_t to fix build with gcc 15.
     (fetchpatch2 {
       url = "https://github.com/ablab/spades/commit/10b6af96ead72fdb19e8e524aa24bdcff9986e76.patch?full_index=1";
-      stripLen = 2;
-      extraPrefix = "";
+      relative = "src";
       hash = "sha256-yAQVqE6DwPe+GZ4VR1cGytaO8NmHz6TUG7EdtbxIuTU=";
     })
   ];

```
