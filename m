From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/34] linux: fix build timestamp
Date: Thu, 10 Dec 2026 02:44:39 +0000
Message-ID: <600131.patch.4cabc8618cf4@nixpkgs.nixlore.dev>
In-Reply-To: <600131@nixpkgs.nixlore.dev>
References: <600131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600131/commits/4cabc8618cf4c6616e5019a8da20ceb05a10f264
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* restore human readable timestamp

Resolves: #599694
Related: https://github.com/NixOS/nixpkgs/pull/571141#discussion_r4851622983
---
 pkgs/os-specific/linux/kernel/build.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 03b32b17ba74..bb0604fe95cb 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -338,7 +338,7 @@ lib.makeOverridable (
 
     makeFlags = [
       "O=$(buildRoot)"
-      "KBUILD_BUILD_TIMESTAMP=@$(SOURCE_DATE_EPOCH)"
+      "KBUILD_BUILD_TIMESTAMP=$(shell date -ud @$(SOURCE_DATE_EPOCH))"
       "KBUILD_BUILD_VERSION=1-NixOS"
 
       "DTC_FLAGS=-@"
