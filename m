From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] devede: clean up substituteInPlace
Date: Sat, 16 May 2026 20:42:15 +0000
Message-ID: <521088.patch.5097dcc21934@nixpkgs.nixlore.dev>
In-Reply-To: <521088@nixpkgs.nixlore.dev>
References: <521088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521088/commits/5097dcc219343c68bc81f611dc896e0c2a1f9f3f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

--replace is deprecated, and the replacement in setup.py no longer matches
anything since the migration to pyproject
---
 pkgs/by-name/de/devede/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/devede/package.nix b/pkgs/by-name/de/devede/package.nix
index c2babf33ef5c..0f4172ce7c72 100644
--- a/pkgs/by-name/de/devede/package.nix
+++ b/pkgs/by-name/de/devede/package.nix
@@ -63,10 +63,9 @@ buildPythonApplication (finalAttrs: {
   ];
 
   postPatch = ''
-    substituteInPlace setup.py --replace "'/usr'," ""
     substituteInPlace src/devedeng/configuration_data.py \
-      --replace "/usr/share" "$out/share" \
-      --replace "/usr/local/share" "$out/share"
+      --replace-fail "/usr/share" "$out/share" \
+      --replace-fail "/usr/local/share" "$out/share"
   '';
 
   # Prevent double wrapping, let the Python wrapper use the args in preFixup.
