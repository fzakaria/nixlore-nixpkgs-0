From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deterministic-uname: add cygwin support
Date: Fri, 02 Jan 2026 16:58:28 +0000
Message-ID: <476296.patch.fa36fef3a493@nixpkgs.nixlore.dev>
In-Reply-To: <476296@nixpkgs.nixlore.dev>
References: <476296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476296/commits/fa36fef3a493ccb2db18d295174e60fe0b0557dd
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deterministic-uname/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/de/deterministic-uname/package.nix b/pkgs/by-name/de/deterministic-uname/package.nix
index 2297a6341507..771803f6b9b5 100644
--- a/pkgs/by-name/de/deterministic-uname/package.nix
+++ b/pkgs/by-name/de/deterministic-uname/package.nix
@@ -35,6 +35,8 @@ replaceVarsWith {
         "Darwin" # darwin isn't in host-os.m4 so where does this come from?
       else if forPlatform.isFreeBSD then
         "FreeBSD"
+      else if forPlatform.isCygwin then
+        "Cygwin"
       else
         "unknown";
 
