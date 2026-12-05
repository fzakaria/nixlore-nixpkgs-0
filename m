From: "mikinol" <sm44aksdmiki13877kfh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireshark: fix slow startup
Date: Sat, 05 Dec 2026 13:39:23 +0000
Message-ID: <597934.patch.93a409abdbe2@nixpkgs.nixlore.dev>
In-Reply-To: <597934@nixpkgs.nixlore.dev>
References: <597934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597934/commits/93a409abdbe2fffd100f9c499ab2178ada69e461
X-GitHub-Login: mikinol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wireshark/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wi/wireshark/package.nix b/pkgs/by-name/wi/wireshark/package.nix
index ea4122aafed4..d9a05601f031 100644
--- a/pkgs/by-name/wi/wireshark/package.nix
+++ b/pkgs/by-name/wi/wireshark/package.nix
@@ -211,6 +211,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   preFixup = ''
     qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+    qtWrapperArgs+=(--unset XDG_DATA_DIRS)
   '';
 
   # This is done to remove some binary wrappers that wrapQtApps adds in *.app directories.
