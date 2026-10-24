From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nfsd: initialize mountd state files before startup
Date: Sat, 24 Oct 2026 01:25:44 +0000
Message-ID: <578120.patch.851381b11d76@nixpkgs.nixlore.dev>
In-Reply-To: <578120@nixpkgs.nixlore.dev>
References: <578120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578120/commits/851381b11d765097164fc7e669ad28c05480cafc
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On fresh NFS servers, mountd can start before etab and rmtab exist. Create the state files before startup; touch preserves existing state.

Validation: native two-machine cold start, five mountd restarts with unchanged etab hash, and NFSv3/v4 writes, fsync, root squash, and locking passed.

Assisted-by: OpenAI Codex (GPT-6)
Assisted-by: OpenAI Codex (GPT-6 Luna)
---
 .../services/network-filesystems/nfsd.nix        | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/nfsd.nix b/nixos/modules/services/network-filesystems/nfsd.nix
index c371def20205..03ba7f2586b0 100644
--- a/nixos/modules/services/network-filesystems/nfsd.nix
+++ b/nixos/modules/services/network-filesystems/nfsd.nix
@@ -159,12 +159,16 @@ in
       restartTriggers = [ exports ];
       serviceConfig.StateDirectory = [ "nfs" ];
 
-      preStart = lib.optionalString cfg.createMountPoints ''
-        # create export directories:
-        # skip comments, take first col which may either be a quoted
-        # "foo bar" or just foo (-> man export)
-        sed '/^#.*/d;s/^"\([^"]*\)".*/\1/;t;s/[ ].*//' ${exports} \
-        | xargs -d '\n' mkdir -p
+      preStart = ''
+        touch /var/lib/nfs/etab /var/lib/nfs/rmtab
+
+        ${lib.optionalString cfg.createMountPoints ''
+          # create export directories:
+          # skip comments, take first col which may either be a quoted
+          # "foo bar" or just foo (-> man export)
+          sed '/^#.*/d;s/^"\([^"]*\)".*/\1/;t;s/[ ].*//' ${exports} \
+          | xargs -d '\n' mkdir -p
+        ''}
       '';
     };
 
