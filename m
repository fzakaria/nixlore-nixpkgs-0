From: "Elias Hanelt" <eliash@beecorp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] cadence-allegro-free: silence wine noise and override cryptbase
Date: Fri, 22 May 2026 00:45:58 +0000
Message-ID: <522856.patch.a5918fc5ac64@nixpkgs.nixlore.dev>
In-Reply-To: <522856@nixpkgs.nixlore.dev>
References: <522856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522856/commits/a5918fc5ac649a56e5f8688fa56f2a321bcb3ae6
X-GitHub-Login: beeelias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The viewer crashed with STATUS_STACK_BUFFER_OVERRUN (0xc0000409) because
Wine could not resolve the advapi32 -> cryptbase.SystemFunction036
(RtlGenRandom) forward; force the builtin cryptbase implementation to
fix it. Also quiet the unrelated `fixme:` spam by defaulting WINEDEBUG
to surface only seh/module errors (overridable via the environment).
---
 pkgs/by-name/ca/cadence-allegro-free/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cadence-allegro-free/package.nix b/pkgs/by-name/ca/cadence-allegro-free/package.nix
index c9aaefad4cf1..2c6dde501f03 100644
--- a/pkgs/by-name/ca/cadence-allegro-free/package.nix
+++ b/pkgs/by-name/ca/cadence-allegro-free/package.nix
@@ -16,7 +16,8 @@ let
   wineEnv = ''
     export WINEPREFIX="${winePrefix}"
     export WINEARCH=win64
-    export WINEDLLOVERRIDES="mscoree=n;mshtml=n"
+    export WINEDLLOVERRIDES="mscoree=n;mshtml=n;cryptbase=b"
+    export WINEDEBUG="''${WINEDEBUG:--all,err+seh,err+module}"
     export PATH="${wine}/bin:$PATH"
   '';
 
