From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] netbsd.headers: take the version from the scope
Date: Tue, 13 Oct 2026 18:40:39 +0000
Message-ID: <573715.patch.e4d8deb59774@nixpkgs.nixlore.dev>
In-Reply-To: <573715@nixpkgs.nixlore.dev>
References: <573715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573715/commits/e4d8deb597744318508261e0e02df980e9456674
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`name` was the literal `"netbsd-headers-9.2"`, so the join advertised 9.2
while joining 11.0 inputs. Take `version` from the scope like everything
else.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/os-specific/bsd/netbsd/pkgs/headers.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/headers.nix b/pkgs/os-specific/bsd/netbsd/pkgs/headers.nix
index 40615b2722d5..a1837250ea99 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/headers.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/headers.nix
@@ -4,10 +4,11 @@
   include,
   sys-headers,
   libpthread-headers,
+  version,
 }:
 
 symlinkJoin {
-  name = "netbsd-headers-9.2";
+  name = "netbsd-headers-${version}";
   paths = [
     include
     sys-headers
