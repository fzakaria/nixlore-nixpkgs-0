From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] cygwin-dll-link: replace escaped space with quoting
Date: Fri, 02 Jan 2026 17:03:30 +0000
Message-ID: <476301.patch.a934e8a9e5a7@nixpkgs.nixlore.dev>
In-Reply-To: <476301@nixpkgs.nixlore.dev>
References: <476301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476301/commits/a934e8a9e5a701efa45279def48d7aa097fe2db8
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/cygwin/cygwin-dll-link-hook/cygwin-dll-link.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/cygwin/cygwin-dll-link-hook/cygwin-dll-link.sh b/pkgs/os-specific/cygwin/cygwin-dll-link-hook/cygwin-dll-link.sh
index 006dc0408cd0..95e63b5458ab 100644
--- a/pkgs/os-specific/cygwin/cygwin-dll-link-hook/cygwin-dll-link.sh
+++ b/pkgs/os-specific/cygwin/cygwin-dll-link-hook/cygwin-dll-link.sh
@@ -88,7 +88,7 @@ _linkDeps() {
         fi
       fi
       echo '    linking to:' "$dllPath"
-      CYGWIN+=\ winsymlinks:nativestrict ln -sr "$dllPath" "$dir"
+      CYGWIN+=' winsymlinks:nativestrict' ln -sr "$dllPath" "$dir"
       _linkDeps "$dllPath" "$dir"
     fi
     _linkDeps_visited[$dir/$dll]=1
