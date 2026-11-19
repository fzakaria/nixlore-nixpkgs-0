From: "David McFarland" <corngood@corngood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] dotnet/source: disable signature check on source tarballs
Date: Thu, 19 Nov 2026 18:17:13 +0000
Message-ID: <590548.patch.adaa211667ab@nixpkgs.nixlore.dev>
In-Reply-To: <590548@nixpkgs.nixlore.dev>
References: <590548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590548/commits/adaa211667ab2e965d112b79bf1cd16ee78032a8
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3b5052104d781ea7afee854c9a72b4e1087db677)
---
 pkgs/development/compilers/dotnet/source/update.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/source/update.sh b/pkgs/development/compilers/dotnet/source/update.sh
index ea4095221f09..101314175b56 100755
--- a/pkgs/development/compilers/dotnet/source/update.sh
+++ b/pkgs/development/compilers/dotnet/source/update.sh
@@ -91,7 +91,8 @@ EOF
         mkdir -m 700 -p $GNUPGHOME
         trap 'gpgconf --kill all' EXIT
         gpg --no-autostart --batch --import release-key-2023.asc
-        gpg --no-autostart --batch --verify release.sig "$tarball"
+        # TODO: enable when signatures are fixed (https://github.com/dotnet/source-build/issues/5679)
+        # gpg --no-autostart --batch --verify release.sig "$tarball"
       )
     fi
 
