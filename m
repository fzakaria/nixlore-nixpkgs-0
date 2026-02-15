From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zlib: disable static output on windows
Date: Sun, 15 Feb 2026 09:22:00 +0000
Message-ID: <490607.patch.09fafb198f01@nixpkgs.nixlore.dev>
In-Reply-To: <490607@nixpkgs.nixlore.dev>
References: <490607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490607/commits/09fafb198f01a0aa9ea52650ba8a535d0cacc84e
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The install script ignores the configured libdir in case of
windows. We could move it manually like it was done before
<https://github.com/NixOS/nixpkgs/pull/476830> but even before that we
did not move `libz.dll.a` so I think it makes sense to just disable this
split on windows.

Fixes: https://github.com/NixOS/nixpkgs/pull/476830#issuecomment-3902993079
Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/development/libraries/zlib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
index 2329e91c87e7..d7f8229e17a9 100644
--- a/pkgs/development/libraries/zlib/default.nix
+++ b/pkgs/development/libraries/zlib/default.nix
@@ -6,7 +6,7 @@
   static ? true,
   # If true, a separate .static output is created and the .a is moved there.
   # If false, and if `{ static = true; }`, the .a stays in the main output.
-  splitStaticOutput ? shared && static,
+  splitStaticOutput ? shared && static && !stdenv.hostPlatform.isWindows,
   testers,
   minizip,
 }:
