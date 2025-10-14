From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed-editor-fhs: include openssl by default
Date: Tue, 14 Oct 2025 13:30:34 +0000
Message-ID: <451952.patch.b6a68ab138af@nixpkgs.nixlore.dev>
In-Reply-To: <451952@nixpkgs.nixlore.dev>
References: <451952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451952/commits/b6a68ab138af205d1b19bfa0decd88cb74e7a78e
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required by package-version-server and possibly other language servers
---
 pkgs/by-name/ze/zed-editor/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 0811b18ce66d..1247ce354597 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -72,6 +72,8 @@ let
         (with pkgs; [
           # ld-linux-x86-64-linux.so.2 and others
           glibc
+          # required by at least https://github.com/zed-industries/package-version-server
+          openssl
         ])
         ++ additionalPkgs pkgs;
 
