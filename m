From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripunzip: Do not do extension-based unpack detection
Date: Thu, 15 Oct 2026 15:07:40 +0000
Message-ID: <574494.patch.101e73e2bbec@nixpkgs.nixlore.dev>
In-Reply-To: <574494@nixpkgs.nixlore.dev>
References: <574494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574494/commits/101e73e2bbecb7407ba3e08aa72daebc438f5707
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ripunzip/setup-hook.sh | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ri/ripunzip/setup-hook.sh b/pkgs/by-name/ri/ripunzip/setup-hook.sh
index fc009db4cd3f..d3b04c4cacbc 100644
--- a/pkgs/by-name/ri/ripunzip/setup-hook.sh
+++ b/pkgs/by-name/ri/ripunzip/setup-hook.sh
@@ -1,6 +1,4 @@
 unpackCmdHooks+=(_tryRipunzip)
 _tryRipunzip() {
-    if ! [[ "$curSrc" =~ \.zip$ ]]; then return 1; fi
-
     ripunzip unzip-file "$curSrc" 2> /dev/null
 }
