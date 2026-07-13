From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switch-to-configuration-ng: Die less
Date: Mon, 13 Jul 2026 12:15:28 +0000
Message-ID: <541424.patch.309086ac7cb1@nixpkgs.nixlore.dev>
In-Reply-To: <541424@nixpkgs.nixlore.dev>
References: <541424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541424/commits/309086ac7cb1b574c2fa54cc7ab2b622fced6a37
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is horrible when logind fails (for any reason) and the services
that were stopped already do not get started anymore because stc-ng
died. This replaces the die() with the exit code so regular tooling
should pick up that something failed without the catastrophic events of
services like sshd not running.
---
 pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
index 84a46d64565f..d74fce7b6d19 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
@@ -2376,7 +2376,7 @@ won't take effect until you reboot the system.
     match logind.list_users() {
         Err(err) => {
             eprintln!("Unable to list users with logind: {err}");
-            die();
+            exit_code = 4;
         }
         Ok(users) => {
             for (uid, name, user_dbus_path) in users {
