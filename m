From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcbuild: fix crash when home directory is missing
Date: Fri, 15 Aug 2025 12:43:18 +0000
Message-ID: <433977.patch.4056a90f6949@nixpkgs.nixlore.dev>
In-Reply-To: <433977@nixpkgs.nixlore.dev>
References: <433977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433977/commits/4056a90f6949a0b603ac45f80ff943164e02c6ef
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcbuild/package.nix           |  2 +
 .../patches/fix-no-home-directory-crash.patch | 39 +++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/xc/xcbuild/patches/fix-no-home-directory-crash.patch

diff --git a/pkgs/by-name/xc/xcbuild/package.nix b/pkgs/by-name/xc/xcbuild/package.nix
index cec703c5a6be..7aa83a93fc97 100644
--- a/pkgs/by-name/xc/xcbuild/package.nix
+++ b/pkgs/by-name/xc/xcbuild/package.nix
@@ -81,6 +81,8 @@ stdenv.mkDerivation (finalAttrs: {
     ./patches/Suppress-unknown-key-warnings.patch
     # Don't pipe stdout / stderr of processes launched by xcrun
     ./patches/fix-interactive-apps.patch
+    # Fallback to $HOME and correctly handle missing home directories
+    ./patches/fix-no-home-directory-crash.patch
   ];
 
   prePatch = ''
diff --git a/pkgs/by-name/xc/xcbuild/patches/fix-no-home-directory-crash.patch b/pkgs/by-name/xc/xcbuild/patches/fix-no-home-directory-crash.patch
new file mode 100644
index 000000000000..a4f580045bc5
--- /dev/null
+++ b/pkgs/by-name/xc/xcbuild/patches/fix-no-home-directory-crash.patch
@@ -0,0 +1,39 @@
+From 4da8e2e3e91aa1a92db95c33a62e1e76525e40cc Mon Sep 17 00:00:00 2001
+From: andre4ik3 <andre4ik3@fastmail.com>
+Date: Fri, 15 Aug 2025 09:39:33 +0000
+Subject: [PATCH] Fix crash when no home directory is set
+
+---
+ Libraries/process/Sources/DefaultUser.cpp | 15 +++++++++++----
+ 1 file changed, 11 insertions(+), 4 deletions(-)
+
+diff --git a/Libraries/process/Sources/DefaultUser.cpp b/Libraries/process/Sources/DefaultUser.cpp
+index 54e464e0..466e63cd 100644
+--- a/Libraries/process/Sources/DefaultUser.cpp
++++ b/Libraries/process/Sources/DefaultUser.cpp
+@@ -269,11 +269,18 @@ userHomeDirectory() const
+     CloseHandle(process);
+     return WideStringToString(buffer);
+ #else
+-    char *home = ::getpwuid(::getuid())->pw_dir;
+-    if (home != nullptr) {
++    if (struct passwd const *pw = ::getpwuid(::getuid())) {
++        if (pw->pw_name != nullptr) {
++            return std::string(pw->pw_dir);
++        }
++    }
++
++    // Fallback to $HOME if no home is set
++    const char* home = std::getenv("HOME");
++    if (home && *home) {
+         return std::string(home);
+-    } else {
+-        return ext::nullopt;
+     }
++
++    return ext::nullopt;
+ #endif
+ }
+-- 
+2.50.1
+
