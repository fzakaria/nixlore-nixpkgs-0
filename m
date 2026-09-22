From: "en" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services/hylafax: Refine option descriptions
Date: Tue, 22 Sep 2026 16:22:43 +0000
Message-ID: <565913.patch.f8a5dde82e44@nixpkgs.nixlore.dev>
In-Reply-To: <565913@nixpkgs.nixlore.dev>
References: <565913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565913/commits/f8a5dde82e44dc7e4ae1952c978bafb4dd2b62fc
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/hylafax/options.nix   | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/networking/hylafax/options.nix b/nixos/modules/services/networking/hylafax/options.nix
index ec7adf5af49f..862ce4b63f0a 100644
--- a/nixos/modules/services/networking/hylafax/options.nix
+++ b/nixos/modules/services/networking/hylafax/options.nix
@@ -199,13 +199,15 @@ in
       type = path;
       default = "/etc/hosts.hfaxd";
       description = ''
-        The {file}`hosts.hfaxd`
-        file entry in the spooling area
+        The {file}`hosts.hfaxd` file entry in the spooling area
         will be symlinked to the location given here.
-        This file must exist and be
-        readable only by the `uucp` user.
+        This file must exist and be readable only by the `uucp` user.
         See {manpage}`hosts.hfaxd(5)` for details.
-        This configuration permits access for all users:
+        The example shown below permits access for all users.
+        Note that host-based access can be controlled with
+        {option}`config.systemd.sockets.hylafax-hfaxd.listenStreams`;
+        by default, only `127.0.0.1` is permitted to connect.
+
         ```
           environment.etc."hosts.hfaxd" = {
             mode = "0600";
@@ -213,9 +215,6 @@ in
             text = ".*";
           };
         ```
-        Note that host-based access can be controlled with
-        {option}`config.systemd.sockets.hylafax-hfaxd.listenStreams`;
-        by default, only 127.0.0.1 is permitted to connect.
       '';
     };
 
@@ -306,7 +305,7 @@ in
       default = null;
       example = "daily";
       description = ''
-        purging old files from the spooling area with
+        Purges old files from the spooling area with
         {file}`faxcron` with the given frequency
         (see {manpage}`systemd.time(7)`)
       '';
@@ -346,7 +345,7 @@ in
       default = null;
       example = "daily";
       description = ''
-        Purge old files from the spooling area with
+        Purges old files from the spooling area with
         {file}`faxcron` with the given frequency
         (see {manpage}`systemd.time(7)`).
       '';
