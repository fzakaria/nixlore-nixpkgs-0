From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gitMinimal: build with Rust support
Date: Thu, 24 Sep 2026 13:45:51 +0000
Message-ID: <566516.patch.7b3b08936132@nixpkgs.nixlore.dev>
In-Reply-To: <566516@nixpkgs.nixlore.dev>
References: <566516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566516/commits/7b3b08936132e34e92b741e25789c2035f637501
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git upstream is moving towards making Rust a build requirement, so build
gitMinimal with Rust support now that the Rust bootstrap no longer needs
a gitMinimal built without it.

Assisted-by: GitHub Copilot CLI 1.0.82 / Claude Opus 5
Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>
---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 22cfe067e556..8de8360923cc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1077,7 +1077,6 @@ with pkgs;
     osxkeychainSupport = false;
     pythonSupport = false;
     perlSupport = false;
-    rustSupport = false; # Needed for bootstrap
     withpcre2 = false;
     curl = if stdenv.hostPlatform.isFreeBSD then curlMinimal else curl; # Needed for FreeBSD bootstrap
   };
