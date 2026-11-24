From: "Francis-Gurr" <francis@gurrmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/uwsm: don't restart wayland-wm-env@ on switch
Date: Tue, 24 Nov 2026 23:09:52 +0000
Message-ID: <592729.patch.96a8646fe66e@nixpkgs.nixlore.dev>
In-Reply-To: <592729@nixpkgs.nixlore.dev>
References: <592729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592729/commits/96a8646fe66edc0ffe1a02ec791533692cf2dc87
X-GitHub-Login: Francis-Gurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stopping wayland-wm-env@ on a switch also stops the compositor. This is
because of the dependency chain, wayland-wm@ requires
wayland-session-pre@ which requires wayland-wm-env@.
wayland-wm-env@'s ExecStart contains the uwsm store path, so any uwsm
rebuild triggers this.

Assisted-by: Claude Code 2.1.329 (Claude Opus 5.5)
---
 nixos/modules/programs/wayland/uwsm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/wayland/uwsm.nix b/nixos/modules/programs/wayland/uwsm.nix
index 838ac2ef01de..8ca0534d71a5 100644
--- a/nixos/modules/programs/wayland/uwsm.nix
+++ b/nixos/modules/programs/wayland/uwsm.nix
@@ -41,6 +41,7 @@ let
   sessionServices = [
     "wayland-wm@"
     "wayland-session-bindpid@"
+    "wayland-wm-env@"
   ];
 in
 {
