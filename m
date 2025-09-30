From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] cygwin.newlib-cygwin: fix cygwin build
Date: Tue, 30 Sep 2025 16:25:00 +0000
Message-ID: <447520.patch.c56e88ed88ef@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/c56e88ed88ef57158dbaeb28b4ff5b49b17fd349
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/cygwin/newlib-cygwin/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/cygwin/newlib-cygwin/default.nix b/pkgs/os-specific/cygwin/newlib-cygwin/default.nix
index 22296637442e..d7234e7416cc 100644
--- a/pkgs/os-specific/cygwin/newlib-cygwin/default.nix
+++ b/pkgs/os-specific/cygwin/newlib-cygwin/default.nix
@@ -138,6 +138,9 @@ in
           perl
         ];
 
+        # -lintl from gettext breaks link on cygwin
+        dontAddExtraLibs = stdenv.buildPlatform.isCygwin;
+
         buildInputs = [ w32api ];
 
         makeFlags = [
