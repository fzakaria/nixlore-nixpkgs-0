From: "David McFarland" <corngood@corngood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] dotnet/source: disable signature check on source tarballs
Date: Tue, 10 Nov 2026 21:38:54 +0000
Message-ID: <586420.patch.3b5052104d78@nixpkgs.nixlore.dev>
In-Reply-To: <586420@nixpkgs.nixlore.dev>
References: <586420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586420/commits/3b5052104d781ea7afee854c9a72b4e1087db677
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
