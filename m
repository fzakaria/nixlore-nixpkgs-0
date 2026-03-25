From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linphone: disable automatic update check
Date: Wed, 25 Mar 2026 19:10:52 +0000
Message-ID: <503473.patch.fbbadc3885e8@nixpkgs.nixlore.dev>
In-Reply-To: <503473@nixpkgs.nixlore.dev>
References: <503473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503473/commits/fbbadc3885e86400574ed4083be138780b5cc3f5
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gets rid of the "failed to check for update" message upon application
launch. Nixpkgs is usually quite quick with updates and auto updates are
probably not even working on a nix system.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 .../instant-messengers/linphone/linphone-desktop/default.nix   | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/default.nix b/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/default.nix
index adb2dacb2d5f..387c76c06f04 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/default.nix
@@ -123,6 +123,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     # used in Linphone's CMakeLists.txt
     "-DLINPHONEAPP_VERSION=${finalAttrs.version}"
+
+    # Disable update check
+    "-DENABLE_UPDATE_CHECK=OFF"
   ];
 
   # error: invalid conversion from 'int' to 'const char*'
