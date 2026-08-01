From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] modular-services: fix description on mainExecReload
Date: Sat, 01 Aug 2026 11:31:17 +0000
Message-ID: <548052.patch.1d387153a789@nixpkgs.nixlore.dev>
In-Reply-To: <548052@nixpkgs.nixlore.dev>
References: <548052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548052/commits/1d387153a7899fc828d7524a80963dcd8c551d73
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the description in question turned out correct for `mainExecStart`, not for
`mainExecReload`

Assisted-by: Claude:claude-opus-5
Signed-off-by: cinereal <cinereal@riseup.net>
---
 nixos/modules/system/service/systemd/service.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/service/systemd/service.nix b/nixos/modules/system/service/systemd/service.nix
index e7fa338ff97b..9deb732e2a61 100644
--- a/nixos/modules/system/service/systemd/service.nix
+++ b/nixos/modules/system/service/systemd/service.nix
@@ -118,9 +118,8 @@ in
         Main command line for systemd's ExecReload with systemd's specifier and
         environment variable substitution enabled.
 
-        This option sets the primary ExecRestart entry. Additional ExecReload entries
-        can be added via `systemd.service.serviceConfig.ExecReload` with `lib.mkBefore`
-        or `lib.mkAfter`.
+        This option sets the primary ExecReload entry, and is the way to extend the
+        command line derived from {option}`process.reloadCommand`.
 
         This option allows you to use systemd specifiers like `%n` (unit name),
         `%i` (instance), `%t` (runtime directory), and environment variables using
