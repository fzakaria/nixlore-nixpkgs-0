From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: strip all credential helpers
Date: Tue, 16 Sep 2025 02:00:26 +0000
Message-ID: <443316.patch.7aa75fe61d99@nixpkgs.nixlore.dev>
In-Reply-To: <443316@nixpkgs.nixlore.dev>
References: <443316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443316/commits/7aa75fe61d99ac8c7c2a23c3333f366143c37d8b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was leaving debug information and hence leaking the build
directory in e.g. `git-credential-osxkeychain`.
---
 pkgs/applications/version-management/git/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index 8be72836cf2d..0e3fd51885d6 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -526,7 +526,7 @@ stdenv.mkDerivation (finalAttrs: {
     "lib"
     "libexec"
     "bin"
-    "share/git/contrib/credential/libsecret"
+    "share/git/contrib/credential"
   ];
 
   passthru = {
