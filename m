From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] nixos/tests/firefox: run with nspawn
Date: Fri, 17 Jul 2026 22:48:49 +0000
Message-ID: <543078.patch.3db3dd03b9a3@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078/commits/3db3dd03b9a39ff3996d4872228cc65c5653578b
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox exercises LightDM and X11, plays and records audio, and takes a
screenshot. The preceding changes provide these facilities without
depending on VM devices.

Switch the existing test to nspawn.

Non-scientific benchmark: 75.75s -> 56.47s improvement.

Assisted-by: Codex gpt-5.6-sol xhigh
---
 nixos/tests/firefox.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/firefox.nix b/nixos/tests/firefox.nix
index 0e99767ca80b..63e0ddd68339 100644
--- a/nixos/tests/firefox.nix
+++ b/nixos/tests/firefox.nix
@@ -11,7 +11,7 @@
     maintainers = [ shlevy ];
   };
 
-  nodes.machine =
+  containers.machine =
     { ... }:
 
     {
