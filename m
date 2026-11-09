From: "NilaTheDragon" <nilathedragon@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxyman: fix update scripts
Date: Mon, 09 Nov 2026 00:08:10 +0000
Message-ID: <585188.patch.8225e19a7188@nixpkgs.nixlore.dev>
In-Reply-To: <585188@nixpkgs.nixlore.dev>
References: <585188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585188/commits/8225e19a718807d89bf0b8e42b359f02dc6bf789
X-GitHub-Login: nilathedragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxyman/darwin.nix | 2 ++
 pkgs/by-name/pr/proxyman/linux.nix  | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/by-name/pr/proxyman/darwin.nix b/pkgs/by-name/pr/proxyman/darwin.nix
index fc9d0f1f8059..8a2ed540f185 100644
--- a/pkgs/by-name/pr/proxyman/darwin.nix
+++ b/pkgs/by-name/pr/proxyman/darwin.nix
@@ -10,6 +10,8 @@
 stdenvNoCC.mkDerivation (finalAttrs: {
   inherit pname;
   version = "6.14.0";
+  # Keep update tools from treating the wrapper as the source package.
+  pos = __curPos;
 
   src = fetchurl {
     url = "https://github.com/ProxymanApp/Proxyman/releases/download/${finalAttrs.version}/Proxyman_${finalAttrs.version}.dmg";
diff --git a/pkgs/by-name/pr/proxyman/linux.nix b/pkgs/by-name/pr/proxyman/linux.nix
index efdefd4ba196..fde67e559037 100644
--- a/pkgs/by-name/pr/proxyman/linux.nix
+++ b/pkgs/by-name/pr/proxyman/linux.nix
@@ -36,6 +36,8 @@ let
 in
 appimageTools.wrapAppImage {
   inherit pname version;
+  # Keep update tools from treating the wrapper as the source package.
+  pos = __curPos;
   src = appimageContents;
 
   extraInstallCommands = ''
