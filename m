From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] bash: add mlibc targets to static cross compilation special case
Date: Sat, 19 Jul 2025 22:01:56 +0000
Message-ID: <426772.patch.10ad4f2d5429@nixpkgs.nixlore.dev>
In-Reply-To: <426772@nixpkgs.nixlore.dev>
References: <426772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426772/commits/10ad4f2d5429ed24009a67cb92d51c4fca5cd951
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/bash/5.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index 03761110b942..68542c0c27df 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -93,9 +93,10 @@ lib.warnIf (withDocs != null)
         "bash_cv_getcwd_malloc=yes"
         # This check cannot be performed when cross compiling. The "yes"
         # default is fine for static linking on Linux (weak symbols?) but
-        # not with BSDs, when it does clash with the regular `getenv`.
+        # not with BSDs or mlibc targets, when it does clash with the regular
+        # `getenv`.
         "bash_cv_getenv_redef=${
-          if !(with stdenv.hostPlatform; isStatic && (isOpenBSD || isFreeBSD)) then "yes" else "no"
+          if !(with stdenv.hostPlatform; isStatic && (isOpenBSD || isFreeBSD || isMlibc)) then "yes" else "no"
         }"
       ]
       ++ lib.optionals stdenv.hostPlatform.isCygwin [
