From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libev: fix cygwin build
Date: Fri, 05 Dec 2025 18:56:48 +0000
Message-ID: <468197.patch.7e5a44f95b78@nixpkgs.nixlore.dev>
In-Reply-To: <468197@nixpkgs.nixlore.dev>
References: <468197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468197/commits/7e5a44f95b78bc4c3bf43dd2fc4ea5792feb36a0
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libev/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libev/package.nix b/pkgs/by-name/li/libev/package.nix
index cf0f426f96b2..cd26897d382d 100644
--- a/pkgs/by-name/li/libev/package.nix
+++ b/pkgs/by-name/li/libev/package.nix
@@ -25,6 +25,10 @@ stdenv.mkDerivation rec {
 
   configureFlags = lib.optional static "LDFLAGS=-static";
 
+  makeFlags =
+    # doing this in configureFlags causes configure to fail
+    lib.optional (!static && stdenv.hostPlatform.isCygwin) "LDFLAGS=-no-undefined";
+
   meta = {
     description = "High-performance event loop/event model with lots of features";
     maintainers = [ lib.maintainers.raskin ];
