From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unzip: Do not do extension-based unpack detection
Date: Thu, 15 Oct 2026 15:18:41 +0000
Message-ID: <574500.patch.e3743d4c7a54@nixpkgs.nixlore.dev>
In-Reply-To: <574500@nixpkgs.nixlore.dev>
References: <574500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574500/commits/e3743d4c7a545da1acc2bcf3e63ac8a48ed95a4b
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unzip/setup-hook.sh | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/un/unzip/setup-hook.sh b/pkgs/by-name/un/unzip/setup-hook.sh
index 99c63f68e940..f921497df42a 100644
--- a/pkgs/by-name/un/unzip/setup-hook.sh
+++ b/pkgs/by-name/un/unzip/setup-hook.sh
@@ -1,7 +1,5 @@
 unpackCmdHooks+=(_tryUnzip)
 _tryUnzip() {
-    if ! [[ "$curSrc" =~ \.zip$ ]]; then return 1; fi
-
     # UTF-8 locale is needed for unzip on glibc to handle UTF-8 symbols:
     #   https://github.com/NixOS/nixpkgs/issues/176225#issuecomment-1146617263
     # Otherwise unzip unpacks escaped file names as if '-U' options was in effect.
