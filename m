From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tailscale: skip TestDNSTrampleRecovery
Date: Tue, 20 Jan 2026 04:18:33 +0000
Message-ID: <481847.patch.f0c9abd01234@nixpkgs.nixlore.dev>
In-Reply-To: <481847@nixpkgs.nixlore.dev>
References: <481847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481847/commits/f0c9abd01234eef5d29f541d8211910a263490b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test was introduced in v1.94.0 (commit 1dfdee852) and uses Go's
testing/synctest package. However, it calls gonotify.NewDirWatcher()
inside the synctest bubble, which spawns goroutines that block on
inotify syscalls. These syscalls are outside synctest's control,
causing the test to hang for 600 seconds before timing out.
---
 pkgs/by-name/ta/tailscale/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 31345c7f39cd..81f74dbe0a5b 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -155,6 +155,10 @@ buildGoModule (finalAttrs: {
 
         # Fails because we vendor dependencies
         "TestLicenseHeaders"
+
+        # Uses testing/synctest with gonotify.DirWatcher which spawns goroutines
+        # that block on inotify syscalls incompatible with synctest's bubble mechanism
+        "TestDNSTrampleRecovery"
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         # syscall default route interface en0 differs from netstat
