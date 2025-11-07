From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] moonfire-nvr: Fix unstable UI path.
Date: Fri, 07 Nov 2025 16:28:33 +0000
Message-ID: <459504.patch.c8c2d706a538@nixpkgs.nixlore.dev>
In-Reply-To: <459504@nixpkgs.nixlore.dev>
References: <459504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459504/commits/c8c2d706a538cfdec2d6793d7a75bd400a4a01a0
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See
https://github.com/NixOS/nixpkgs/pull/243261#pullrequestreview-1793813904

Fixes the symlink from being e.g.

    /nix/store/c0v8rfg69c042ck81vbmfhqgmlsbp2jd-moonfire-nvr-0.7.7/lib/ui/n9c8ijzh0ndgp6s5h88ix41wfhfxycpz-moonfire-nvr-ui-0.7.7 -> /nix/store/n9c8ijzh0ndgp6s5h88ix41wfhfxycpz-moonfire-nvr-ui-0.7.7/

to being

    /nix/store/c0v8rfg69c042ck81vbmfhqgmlsbp2jd-moonfire-nvr-0.7.7/lib/ui -> /nix/store/n9c8ijzh0ndgp6s5h88ix41wfhfxycpz-moonfire-nvr-ui-0.7.7/

Most likely this was caused by a misunderstanding of how
`ln -s target linkname` works:
If the `linkname` already exists and is a directory,
it creates the link _inside_ it, with the link's filename
being the basename of `target`.
---
 pkgs/by-name/mo/moonfire-nvr/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/moonfire-nvr/package.nix b/pkgs/by-name/mo/moonfire-nvr/package.nix
index 6ea4fd50c06d..f01c61d8cbd8 100644
--- a/pkgs/by-name/mo/moonfire-nvr/package.nix
+++ b/pkgs/by-name/mo/moonfire-nvr/package.nix
@@ -63,7 +63,7 @@ rustPlatform.buildRustPackage {
   ];
 
   postInstall = ''
-    mkdir -p $out/lib/ui
+    mkdir -p $out/lib
     ln -s ${ui} $out/lib/ui
   '';
 
