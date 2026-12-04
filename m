From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] colord: enable strictDeps
Date: Fri, 04 Dec 2026 08:12:59 +0000
Message-ID: <597402.patch.7d331f245fd1@nixpkgs.nixlore.dev>
In-Reply-To: <597402@nixpkgs.nixlore.dev>
References: <597402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597402/commits/7d331f245fd1f06327bdb4b002cc35f4ad586052
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/colord/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/colord/package.nix b/pkgs/by-name/co/colord/package.nix
index b240c457e964..64ace846a039 100644
--- a/pkgs/by-name/co/colord/package.nix
+++ b/pkgs/by-name/co/colord/package.nix
@@ -77,6 +77,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonBool "udev_rules" (lib.elem "udev" udev.meta.pkgConfigModules))
   ];
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     docbook_xml_dtd_412
     docbook_xsl
