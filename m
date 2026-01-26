From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deadbeef-with-plugins: set pname and version instead of name
Date: Mon, 26 Jan 2026 18:36:28 +0000
Message-ID: <484110.patch.d4604f7007e4@nixpkgs.nixlore.dev>
In-Reply-To: <484110@nixpkgs.nixlore.dev>
References: <484110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484110/commits/d4604f7007e406f186b1daefe612ed7443ac942b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/deadbeef/wrapper.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/deadbeef/wrapper.nix b/pkgs/applications/audio/deadbeef/wrapper.nix
index c3074e7b2e07..c5bc3de9541c 100644
--- a/pkgs/applications/audio/deadbeef/wrapper.nix
+++ b/pkgs/applications/audio/deadbeef/wrapper.nix
@@ -6,7 +6,8 @@
 }:
 
 symlinkJoin {
-  name = "deadbeef-with-plugins-${deadbeef.version}";
+  pname = "deadbeef-with-plugins";
+  inherit (deadbeef) version;
 
   paths = [ deadbeef ] ++ plugins;
 
