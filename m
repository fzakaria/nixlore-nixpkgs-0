From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openbao: declarative plugin does not work well with NixOS
Date: Wed, 29 Apr 2026 15:54:15 +0000
Message-ID: <513847.c4345350066@nixpkgs.nixlore.dev>
In-Reply-To: <513847@nixpkgs.nixlore.dev>
References: <513847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513847#issuecomment-4345350066
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I use this patch to enable OCI plugin image to be extracted into StateDirectory and successfully registered them:
Patch
```
diff --git a/vault/plugin_catalog.go b/vault/plugin_catalog.go
index 4d22cb2355..2e6f80df0a 100644
--- a/vault/plugin_catalog.go
+++ b/vault/plugin_catalog.go
@@ -1095,7 +1095,16 @@ func (c *PluginCatalog) setInternal(ctx context.Context, name string, pluginType
 
 		// Format: <plugin_directory>/.oci-cache/<plugin_slug>/<sha256_prefix>
 		shaPrefix := hex.EncodeToString(sha256)[:8]
-		ociCachePath := filepath.Join(c.directory, oci.PluginCacheDir, fmt.Sprintf("%s-%s", pluginType.String(), name), shaPrefix)
+		ociCachePath := ""
+		if strings.HasPrefix(commandFull, "/var/lib") {
+			stem, _ := strings.CutPrefix(c.directory, "/var/lib")
+			targetStateDir := filepath.Join("/var/lib/private", stem)
+			if strings.HasPrefix(symAbs, targetStateDir) {
+				ociCachePath = filepath.Join(targetStateDir, oci.PluginCacheDir, fmt.Sprintf("%s-%s", pluginType.String(), name), shaPrefix)
+			}
+		} else {
+			ociCachePath = filepath.Join(c.directory, oci.PluginCacheDir, fmt.Sprintf("%s-%s", pluginType.String(), name), shaPrefix)
+		}
 		if symAbs != ociCachePath {
 			return nil, errors.New("cannot execute files outside of configured plugin directory")
 		}

```
 but OpenBao cannot execute them:

Logs
```
Apr 29 23:05:30 bao[1512]: 2026-04-29T23:05:30.409+0800 [INFO]  core: security barrier not initialized
Apr 29 23:05:30 bao[1512]: 2026-04-29T23:05:30.410+0800 [INFO]  storage.raft: creating Raft: config="&raft.Config{ProtocolVersion:3, HeartbeatTimeout:5000000000, ElectionTimeout:5000000000, CommitTimeout:50000000, MaxAppendEntries:64, BatchApplyCh:true, ShutdownOnRemove:true, TrailingLogs:0x2800, SnapshotInterval:120000000000, SnapshotThreshold:0x2000, LeaderLeaseTimeout:2500000000, LocalID:\"3a9d1770-8a14-89a8-bb3c-5e1ee2774e81\", NotifyCh:(chan<- bool)(0xc0009ae580), LogOutput:io.Writer(nil), LogLevel:\"DEBUG\", Logger:(*hclog.interceptLogger)(0xc0009b8120), NoSnapshotRestoreOnStart:true, PreVoteDisabled:false, NoLegacyTelemetry:false, skipStartup:false}"
Apr 29 23:05:30 bao[1512]: 2026-04-29T23:05:30.411+0800 [INFO]  storage.raft: initial configuration: index=1 servers="[{Suffrage:Voter ID:3a9d1770-8a14-89a8-bb3c-5e1ee2774e81 Address:a:8201}]"
Apr 29 23:05:30 bao[1512]: 2026-04-29T23:05:30.411+0800 [INFO]  storage.raft: entering follower state: follower="Node at 3a9d1770-8a14-89a8-bb3c-5e1ee2774e81 [Follower]" leader-address= leader-id=
Apr 29 23:05:31 bao[1512]: 2026-04-29T23:05:31.311+0800 [INFO]  core: security barrier not initialized
Apr 29 23:05:37 bao[1512]: 2026-04-29T23:05:37.164+0800 [WARN]  storage.raft: heartbeat timeout reached, starting election: last-leader-addr= last-leader-id=
Apr 29 23:05:37 bao[1512]: 2026-04-29T23:05:37.164+0800 [INFO]  storage.raft: entering candidate state: node="Node at 3a9d1770-8a14-89a8-bb3c-5e1ee2774e81 [Candidate]" term=2
Apr 29 23:05:37 bao[1512]: 2026-04-29T23:05:37.164+0800 [INFO]  storage.raft: pre-vote successful, starting election: term=2 tally=1 refused=0 votesNeeded=1
Apr 29 23:05:37 bao[1512]: 2026-04-29T23:05:37.165+0800 [INFO]  storage.raft: election won: term=2 tally=1
Apr 29 23:05:37 bao[1512]: 2026-04-29T23:05:37.165+0800 [INFO]  storage.raft: entering leader state: leader="Node at 3a9d1770-8a14-89a8-bb3c-5e1ee2774e81 [Leader]"
Apr 29 23:05:37 bao[1512]: 2026-04-29T23:05:37.171+0800 [INFO]  core: security barrier not initialized
Apr 29 23:05:37 bao[1512]: 2026-04-29T23:05:37.171+0800 [INFO]  core: acquired HA initialization lock
Apr 29 23:05:37 bao[1512]: 2026-04-29T23:05:37.172+0800 [INFO]  core: attempting to join possible raft leader node: leader_addr=https://b:8200
Apr 29 23:05:37 bao[1512]: 2026-04-29T23:05:37.172+0800 [INFO]  core: attempting to join possible raft leader node: leader_addr=https://a:8200
Apr 29 23:05:37 bao[1512]: 2026-04-29T23:05:37.173+0800 [ERROR] core: failed to get raft challenge: leader_addr=https://b:8200 error="error during raft bootstrap init call: Put \"https://b:8200/v1/sys/storage/raft/bootstrap/challenge\": dial tcp b:8200: connect: connection refused"
Apr 29 23:05:37 bao[1512]: 2026-04-29T23:05:37.174+0800 [INFO]  core: security barrier initialized: stored=1 shares=3 threshold=3
Apr 29 23:05:37 bao[1512]: 2026-04-29T23:05:37.176+0800 [INFO]  core: attempting to join possible raft leader node: leader_addr=https://c:8200
Apr 29 23:05:37 bao[1512]: 2026-04-29T23:05:37.187+0800 [INFO]  core: post-unseal setup starting
Apr 29 23:05:37 bao[1512]: 2026-04-29T23:05:37.188+0800 [INFO]  core: loaded wrapping token key
Apr 29 23:05:37 bao[1512]: 2026-04-29T23:05:37.188+0800 [INFO]  core: upgrading plugin information: plugins=[]
Apr 29 23:05:37 bao[1512]: 2026-04-29T23:05:37.188+0800 [INFO]  core: successfully setup plugin catalog: plugin-directory=/var/lib/openbao/plugins
Apr 29 23:05:37 bao[1512]: 2026-04-29T23:05:37.188+0800 [INFO]  core.oci-plugins: starting OCI plugin downloading
Apr 29 23:05:37 bao[1512]: 2026-04-29T23:05:37.188+0800 [INFO]  core.oci-plugins: downloading plugin from OCI registry: plugin=secret-aws url=ghcr.io/openbao/openbao-plugin-secrets-aws:v0.3.0-beta20260326
Apr 29 23:05:37 bao[1512]: 2026-04-29T23:05:37.232+0800 [ERROR] core: failed to get raft challenge: leader_addr=https://c:8200 error="error during raft bootstrap init call: Put \"https://c:8200/v1/sys/storage/raft/bootstrap/challenge\": dial tcp c:8200: connect: connection refused"
Apr 29 23:05:51 bao[1512]: 2026-04-29T23:05:51.506+0800 [INFO]  core.oci-plugins: found plugin binary in OCI image: plugin=secret-aws entry=openbao-plugin-secrets-aws size=24834232
Apr 29 23:05:52 bao[1512]: 2026-04-29T23:05:52.043+0800 [INFO]  core.oci-plugins: successfully downloaded and validated plugin: plugin=secret-aws cached_path=/var/lib/openbao/plugins/.oci-cache/secret-aws/9aaa8f25/openbao-plugin-secrets-aws symlink_path=/var/lib/openbao/plugins/secret-aws-v0.3.0-beta20260326 hash=9aaa8f2597f1bfa98a727a6230d9c7f62f096e1d25607fab3a9f9cc8ce48af7a
Apr 29 23:05:52 bao[1512]: 2026-04-29T23:05:52.043+0800 [INFO]  core.oci-plugins: downloading plugin from OCI registry: plugin=secret-consul url=ghcr.io/openbao/openbao-plugin-secrets-consul:v0.1.0
Apr 29 23:05:53 bao[1512]: 2026-04-29T23:05:53.963+0800 [INFO]  core.oci-plugins: found plugin binary in OCI image: plugin=secret-consul entry=openbao-plugin-secrets-consul size=16474296
Apr 29 23:05:54 bao[1512]: 2026-04-29T23:05:54.218+0800 [INFO]  core.oci-plugins: successfully downloaded and validated plugin: plugin=secret-consul cached_path=/var/lib/openbao/plugins/.oci-cache/secret-consul/5c5f662a/openbao-plugin-secrets-consul symlink_path=/var/lib/openbao/plugins/secret-consul-v0.1.0 hash=5c5f662a7192aad87de37b82b7479c7b6e19d99ef021e8b80ce4d423a5fc8af1
Apr 29 23:05:54 bao[1512]: 2026-04-29T23:05:54.219+0800 [INFO]  core.oci-plugins: downloading plugin from OCI registry: plugin=secret-nomad url=ghcr.io/openbao/openbao-plugin-secrets-nomad:v0.1.5
Apr 29 23:05:55 bao[1512]: 2026-04-29T23:05:55.913+0800 [INFO]  core.oci-plugins: found plugin binary in OCI image: plugin=secret-nomad entry=openbao-plugin-secrets-nomad size=16494776
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.397+0800 [INFO]  core.oci-plugins: successfully downloaded and validated plugin: plugin=secret-nomad cached_path=/var/lib/openbao/plugins/.oci-cache/secret-nomad/a5df5663/openbao-plugin-secrets-nomad symlink_path=/var/lib/openbao/plugins/secret-nomad-v0.1.5 hash=a5df5663520e40bc1d0a6ed5a52e5bb2eab7c2de165f4cc9a0a2fce6604eae09
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.397+0800 [INFO]  core.oci-plugins: OCI plugin downloading completed
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.397+0800 [INFO]  core.oci-plugins: starting OCI plugin registration
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.398+0800 [INFO]  core: registering new declarative plugin: name=aws type=secret version=v0.3.0-beta20260326 sha256=9aaa8f2597f1bfa98a727a6230d9c7f62f096e1d25607fab3a9f9cc8ce48af7a
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.439+0800 [WARN]  core: Error determining plugin version:
Apr 29 23:05:56 bao[1512]:   error=
Apr 29 23:05:56 bao[1512]:   | 1 error occurred:
Apr 29 23:05:56 bao[1512]:   | \t* failed to dispense v4 backend plugin: fork/exec /var/lib/openbao/plugins/secret-aws-v0.3.0-beta20260326: permission denied
Apr 29 23:05:56 bao[1512]:   |
Apr 29 23:05:56 bao[1512]:
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.440+0800 [INFO]  core: registering new declarative plugin: name=consul type=secret version=v0.1.0 sha256=5c5f662a7192aad87de37b82b7479c7b6e19d99ef021e8b80ce4d423a5fc8af1
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.468+0800 [WARN]  core: Error determining plugin version:
Apr 29 23:05:56 bao[1512]:   error=
Apr 29 23:05:56 bao[1512]:   | 1 error occurred:
Apr 29 23:05:56 bao[1512]:   | \t* failed to dispense v4 backend plugin: fork/exec /var/lib/openbao/plugins/secret-consul-v0.1.0: permission denied
Apr 29 23:05:56 bao[1512]:   |
Apr 29 23:05:56 bao[1512]:
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.469+0800 [INFO]  core: registering new declarative plugin: name=nomad type=secret version=v0.1.5 sha256=a5df5663520e40bc1d0a6ed5a52e5bb2eab7c2de165f4cc9a0a2fce6604eae09
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.498+0800 [WARN]  core: Error determining plugin version:
Apr 29 23:05:56 bao[1512]:   error=
Apr 29 23:05:56 bao[1512]:   | 1 error occurred:
Apr 29 23:05:56 bao[1512]:   | \t* failed to dispense v4 backend plugin: fork/exec /var/lib/openbao/plugins/secret-nomad-v0.1.5: permission denied
Apr 29 23:05:56 bao[1512]:   |
Apr 29 23:05:56 bao[1512]:
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.499+0800 [INFO]  core.oci-plugins: OCI plugin registration completed
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.500+0800 [INFO]  core: reading transactional mount table
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.500+0800 [INFO]  core: no mounts in transactional mount table; adding default mount table
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.501+0800 [INFO]  core: successfully mounted: type=cubbyhole version="v2.5.2+builtin.bao" path=cubbyhole/ namespace="ID: root. Path: "
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.502+0800 [INFO]  core: successfully mounted: type=system version="v2.5.2+builtin.bao" path=sys/ namespace="ID: root. Path: "
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.502+0800 [INFO]  core: successfully mounted: type=identity version="v2.5.2+builtin.bao" path=identity/ namespace="ID: root. Path: "
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.505+0800 [INFO]  core: reading transactional auth mount table
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.505+0800 [INFO]  core: no auth mounts in transactional auth mount table; adding default auth mount table
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.506+0800 [INFO]  core: successfully mounted: type=token version="v2.5.2+builtin.bao" path=token/ namespace="ID: root. Path: "
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.506+0800 [INFO]  rollback: Starting the rollback manager with 256 workers
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.507+0800 [INFO]  rollback: starting rollback manager
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.507+0800 [INFO]  core: restoring leases
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.507+0800 [INFO]  expiration: lease restore complete
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.509+0800 [INFO]  identity: entities restored
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.509+0800 [INFO]  identity: groups restored
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.509+0800 [INFO]  core: usage gauge collection is disabled
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.510+0800 [INFO]  core: Recorded vault version: vault version=2.5.2 upgrade time="2026-04-29 15:05:56.509480929 +0000 UTC" build date=""
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.512+0800 [INFO]  core: post-unseal setup complete
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.514+0800 [INFO]  core: root token generated
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.519+0800 [INFO]  core: pre-seal teardown starting
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.519+0800 [INFO]  core: stopping raft active node
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.519+0800 [INFO]  rollback: stopping rollback manager
Apr 29 23:05:56 bao[1512]: 2026-04-29T23:05:56.519+0800 [INFO]  core: pre-seal teardown complete
```
Nothing wrong with file modes:
```
# stat /var/lib/openbao/plugins/secret-aws-v0.3.0-beta20260326
  File: /var/lib/openbao/plugins/secret-aws-v0.3.0-beta20260326 -> .oci-cache/secret-aws/9aaa8f25/openbao-plugin-secrets-aws
  Size: 57              Blocks: 0          IO Block: 4096   symbolic link
Device: 8,3     Inode: 82          Links: 1
Access: (0777/lrwxrwxrwx)  Uid: (65534/  nobody)   Gid: (65534/ nogroup)
Access: 2026-04-29 23:05:52.042015152 +0800
Modify: 2026-04-29 23:05:52.042015152 +0800
Change: 2026-04-29 23:05:52.042015152 +0800
 Birth: 2026-04-29 23:05:52.042015152 +0800

# stat /var/lib/openbao/plugins/.oci-cache/secret-aws/9aaa8f25/openbao-plugin-secrets-aws
  File: /var/lib/openbao/plugins/.oci-cache/secret-aws/9aaa8f25/openbao-plugin-secrets-aws
  Size: 24834232        Blocks: 48512      IO Block: 4096   regular file
Device: 8,3     Inode: 81          Links: 1
Access: (0755/-rwxr-xr-x)  Uid: (65534/  nobody)   Gid: (65534/ nogroup)
Access: 2026-04-29 23:05:51.505999444 +0800
Modify: 2026-04-29 23:05:52.025014654 +0800
Change: 2026-04-29 23:05:52.025014654 +0800
 Birth: 2026-04-29 23:05:51.505999444 +0800
```
