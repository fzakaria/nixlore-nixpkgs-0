From: "mood" <mood.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/27] nixos/kopia: preserve repository argument boundaries
Date: Fri, 27 Feb 2026 16:46:40 +0000
Message-ID: <494870.patch.1dbdc9514710@nixpkgs.nixlore.dev>
In-Reply-To: <494870@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870/commits/1dbdc9514710ea5b8a36c5b01f9f9d78df0e993f
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../backup/kopia/repository-service.nix       | 35 +++++++++----------
 1 file changed, 17 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/backup/kopia/repository-service.nix b/nixos/modules/services/backup/kopia/repository-service.nix
index ad80b90f3db0..8492cfce1df3 100644
--- a/nixos/modules/services/backup/kopia/repository-service.nix
+++ b/nixos/modules/services/backup/kopia/repository-service.nix
@@ -330,10 +330,9 @@ in
         in
         if valueFile != null then ''${prefix}${varName}="$(cat ${lib.escapeShellArg valueFile})"'' else "";
 
-      # Generate the connect-or-create script body for a given backend type and args variable.
-      mkConnectOrCreate = kopiaExe: backendType: argsVar: ''
-        if ! ${kopiaExe} repository connect ${backendType} ''$${argsVar}; then
-          ${kopiaExe} repository create ${backendType} ''$${argsVar}
+      mkConnectOrCreate = kopiaExe: backendType: ''
+        if ! ${kopiaExe} repository connect ${backendType} "''${REPO_ARGS[@]}"; then
+          ${kopiaExe} repository create ${backendType} "''${REPO_ARGS[@]}"
         fi
       '';
     in
@@ -415,8 +414,8 @@ in
           mkScriptBody =
             if repo ? filesystem then
               ''
-                REPO_ARGS="--path ${lib.escapeShellArg repo.filesystem.path}"
-                ${mkConnectOrCreate kopiaExe "filesystem" "REPO_ARGS"}
+                REPO_ARGS=( --path ${lib.escapeShellArg repo.filesystem.path} )
+                ${mkConnectOrCreate kopiaExe "filesystem"}
               ''
             else if repo ? s3 then
               let
@@ -435,11 +434,11 @@ in
                   varName = "AWS_SESSION_TOKEN";
                   valueFile = s3.sessionTokenFile;
                 }}
-                REPO_ARGS="--bucket ${lib.escapeShellArg s3.bucket} --endpoint ${lib.escapeShellArg s3.endpoint} --region ${lib.escapeShellArg s3.region}"
+                REPO_ARGS=( --bucket ${lib.escapeShellArg s3.bucket} --endpoint ${lib.escapeShellArg s3.endpoint} --region ${lib.escapeShellArg s3.region} )
                 ${lib.optionalString s3.disableTLS ''
-                  REPO_ARGS="$REPO_ARGS --disable-tls"
+                  REPO_ARGS+=( --disable-tls )
                 ''}
-                ${mkConnectOrCreate kopiaExe "s3" "REPO_ARGS"}
+                ${mkConnectOrCreate kopiaExe "s3"}
               ''
             else if repo ? sftp then
               let
@@ -454,16 +453,16 @@ in
                 ${lib.optionalString (sftp.host != null) ''
                   SFTP_HOST=${lib.escapeShellArg sftp.host}
                 ''}
-                REPO_ARGS="--path ${lib.escapeShellArg sftp.path} --host $SFTP_HOST --port ${toString sftp.port} --username ${lib.escapeShellArg sftp.username}"
+                REPO_ARGS=( --path ${lib.escapeShellArg sftp.path} --host "$SFTP_HOST" --port ${toString sftp.port} --username ${lib.escapeShellArg sftp.username} )
                 ${lib.optionalString (sftp.keyFile != null) ''
-                  REPO_ARGS="$REPO_ARGS --keyfile ${lib.escapeShellArg sftp.keyFile}"
+                  REPO_ARGS+=( --keyfile ${lib.escapeShellArg sftp.keyFile} )
                 ''}
-                REPO_ARGS="$REPO_ARGS --known-hosts ${lib.escapeShellArg sftp.knownHostsFile}"
+                REPO_ARGS+=( --known-hosts ${lib.escapeShellArg sftp.knownHostsFile} )
                 # TODO: waiting upstream fix(https://github.com/kopia/kopia/issues/5180)
                 ${lib.optionalString (sftp.passwordFile != null) ''
-                  REPO_ARGS="$REPO_ARGS --sftp-password $(cat ${lib.escapeShellArg sftp.passwordFile})"
+                  REPO_ARGS+=( --sftp-password "$(cat ${lib.escapeShellArg sftp.passwordFile})" )
                 ''}
-                ${mkConnectOrCreate kopiaExe "sftp" "REPO_ARGS"}
+                ${mkConnectOrCreate kopiaExe "sftp"}
               ''
             else
               let
@@ -478,12 +477,12 @@ in
                 ${lib.optionalString (dav.url != null) ''
                   WEBDAV_URL=${lib.escapeShellArg dav.url}
                 ''}
-                REPO_ARGS="--url $WEBDAV_URL"
+                REPO_ARGS=( --url "$WEBDAV_URL" )
                 ${lib.optionalString dav.flat ''
-                  REPO_ARGS="$REPO_ARGS --flat"
+                  REPO_ARGS+=( --flat )
                 ''}
                 ${lib.optionalString dav.atomicWrites ''
-                  REPO_ARGS="$REPO_ARGS --atomic-writes"
+                  REPO_ARGS+=( --atomic-writes )
                 ''}
                 ${mkCredentialFileExport {
                   varName = "KOPIA_WEBDAV_USERNAME";
@@ -496,7 +495,7 @@ in
                   varName = "KOPIA_WEBDAV_PASSWORD";
                   valueFile = dav.passwordFile;
                 }}
-                ${mkConnectOrCreate kopiaExe "webdav" "REPO_ARGS"}
+                ${mkConnectOrCreate kopiaExe "webdav"}
               '';
 
           startScript = pkgs.writeShellScript "kopia-repository-connect-${name}" ''
