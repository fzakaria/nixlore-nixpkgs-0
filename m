From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libvmaf: enable strictDeps
Date: Sat, 31 Oct 2026 12:50:18 +0000
Message-ID: <581394.patch.c6353942582b@nixpkgs.nixlore.dev>
In-Reply-To: <581394@nixpkgs.nixlore.dev>
References: <581394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581394/commits/c6353942582bee5c6ae949077503b391fd6dbbea
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvmaf/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libvmaf/package.nix b/pkgs/by-name/li/libvmaf/package.nix
index b3fc10510f58..5a177cd4b993 100644
--- a/pkgs/by-name/li/libvmaf/package.nix
+++ b/pkgs/by-name/li/libvmaf/package.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
     (buildPackages.callPackage ./xxd.nix { })
   ];
 
+  strictDeps = true;
+
   postPatch = lib.optionalString stdenv.hostPlatform.isFreeBSD ''
     substituteInPlace meson.build --replace-fail '_XOPEN_SOURCE=600' '_XOPEN_SOURCE=700'
   '';
