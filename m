From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vdrPlugins: set pname
Date: Tue, 03 Feb 2026 22:40:26 +0000
Message-ID: <486728.patch.51f01600e7b9@nixpkgs.nixlore.dev>
In-Reply-To: <486728@nixpkgs.nixlore.dev>
References: <486728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486728/commits/51f01600e7b93ae64e55670bbdffd1ac10d4dce3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vdr/plugins.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/vdr/plugins.nix b/pkgs/applications/video/vdr/plugins.nix
index a6e98470e40b..944c8302b6fa 100644
--- a/pkgs/applications/video/vdr/plugins.nix
+++ b/pkgs/applications/video/vdr/plugins.nix
@@ -13,8 +13,9 @@ let
   mkPlugin =
     name:
     stdenv.mkDerivation {
-      name = "vdr-${name}-${vdr.version}";
-      inherit (vdr) src;
+      pname = name;
+      inherit (vdr) src version;
+
       buildInputs = [ vdr ];
       preConfigure = "cd PLUGINS/src/${name}";
       installFlags = [ "DESTDIR=$(out)" ];
