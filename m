From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: 0.18.1 -> 0.19.0
Date: Thu, 11 Jun 2026 03:12:58 +0000
Message-ID: <530032.c4676844971@nixpkgs.nixlore.dev>
In-Reply-To: <530032@nixpkgs.nixlore.dev>
References: <530032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530032#issuecomment-4676844971
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This command explicitly lists the excluded files, which ends up including them after all because of https://github.com/restic/restic/pull/21797:
https://github.com/NixOS/nixpkgs/blob/010388ff68e53230d981948366b96f2a22e313af/nixos/tests/restic.nix#L133
This is how I'd fix the test:
```diff
diff --git a/nixos/tests/restic.nix b/nixos/tests/restic.nix
index 68ce843879b3..3b3ef6380722 100644
--- a/nixos/tests/restic.nix
+++ b/nixos/tests/restic.nix
@@ -122,7 +122,7 @@ in
             ];
           };
           remote-from-file-backup = {
-            inherit passwordFile exclude pruneOpts;
+            inherit passwordFile pruneOpts;
             initialize = true;
             repositoryFile = pkgs.writeText "repositoryFile" remoteFromFileRepository;
             paths = [
@@ -130,7 +130,8 @@ in
               "/opt/a_dir/a_file_2"
             ];
             dynamicFilesFrom = ''
-              find /opt -mindepth 1 -maxdepth 1 ! -name a_dir # all files in /opt except for a_dir
+              # all files in /opt except for a_dir and excluded_file_*
+              find /opt -mindepth 1 -maxdepth 1 ! -name a_dir ! -name excluded_file_*
             '';
           };
           remote-from-command-backup = {
```
Please include something like that in the commit updating restic.
