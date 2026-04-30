From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openbao: declarative plugin does not work well with NixOS
Date: Thu, 30 Apr 2026 11:57:31 +0000
Message-ID: <513847.c4352241828@nixpkgs.nixlore.dev>
In-Reply-To: <513847@nixpkgs.nixlore.dev>
References: <513847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513847#issuecomment-4352241828
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Yes I thought so, and I think all of *Directory variants are all mounted noexec. So adding `/var/lib/openbao` and `/var/lib/private/openbao` to `ExecPath` do not work.
> > _sigh_ I believe putting the directory into impermanence persistence directory could work, but how do I set up that directory's ownership and permission, so it's private to bao and can be used via `ReadWritePath=` and `ExecPath=`?
>
> It's `ExecPaths=` not `ExecPath=`.
>

I was blind; I just added the private state directory into `ExecPaths` and systemd does removed `noexec` from it! I thought that was not overridable. And mounting plugins actually works:
```
# cat /etc/systemd/system/openbao.service
...
ExecPaths=/var/lib/private/openbao
ExecReload=/nix/store/vzx1mi9c0xfadmsm9dhd83d005cb1qs9-coreutils-9.8/bin/kill -SIGHUP $MAINPID
ExecStart=/nix/store/hxf88gvdq7bm6gz3dqa2hk1hz7q0k50k-openbao-2.5.2/bin/bao server -config /nix/store/rvcn7r7nxf4xa1if71pz3y4h3wg2j9vm-openbao.hcl.json
...
StateDirectory=openbao
StateDirectoryMode=0700
```
```
# cat /proc/816/mounts
...
tmpfs /var/lib/private tmpfs ro,nosuid,nodev,noexec,size=4096k,nr_inodes=1024,mode=755 0 0
/dev/sda3 /var/lib/private/openbao ext4 rw,nosuid,nodev,noatime,idmapped 0 0
```
```
# journalctl -fu openbao
Apr 30 19:47:03 bao[816]:                Log Level:
Apr 30 19:47:03 bao[816]:            Recovery Mode: false
Apr 30 19:47:03 bao[816]:                  Storage: raft (HA available)
Apr 30 19:47:03 bao[816]:                  Version: OpenBao v2.5.2
Apr 30 19:47:03 bao[816]:              Version Sha: refs/tags/v2.5.2
Apr 30 19:47:03 bao[816]: ==> OpenBao server started! Log data will stream in below:
Apr 30 19:47:03 bao[816]: 2026-04-30T19:47:03.934+0800 [INFO]  core: Initializing version history cache for core
Apr 30 19:47:03 bao[816]: 2026-04-30T19:47:03.936+0800 [INFO]  core: raft retry join initiated
Apr 30 19:47:03 systemd[1]: Started OpenBao - A tool for managing secrets.
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.581+0800 [INFO]  core.cluster-listener.tcp: starting listener: listener_address=[::]:8201
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.581+0800 [INFO]  core.cluster-listener: serving cluster requests: cluster_listen_address=[::]:8201
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.583+0800 [INFO]  storage.raft: creating Raft: config="&raft.Config{ProtocolVersion:3, HeartbeatTimeout:15000000000, ElectionTimeout:15000000000, CommitTimeout:50000000, MaxAppendEntries:64, BatchApplyCh:true, ShutdownOnRemove:true, TrailingLogs:0x2800, SnapshotInterval:120000000000, SnapshotThreshold:0x2000, LeaderLeaseTimeout:2500000000, LocalID:\"3a9d1770-8a14-89a8-bb3c-5e1ee2774e81\", NotifyCh:(chan<- bool)(0xc000a28380), LogOutput:io.Writer(nil), LogLevel:\"DEBUG\", Logger:(*hclog.interceptLogger)(0xc00090d620), NoSnapshotRestoreOnStart:true, PreVoteDisabled:false, NoLegacyTelemetry:false, skipStartup:false}"
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.584+0800 [INFO]  storage.raft: initial configuration: index=52 servers="[{Suffrage:Voter ID:3a9d1770-8a14-89a8-bb3c-5e1ee2774e81 Address:<node-a>:8201} {Suffrage:Voter ID:b149ab89-510a-549c-33ee-e984f278a8c5 Address:<node-b>:8201}]"
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.584+0800 [INFO]  core: vault is unsealed
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.584+0800 [INFO]  storage.raft: entering follower state: follower="Node at <node-a>:8201 [Follower]" leader-address= leader-id=
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.584+0800 [INFO]  core: entering standby mode
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.585+0800 [INFO]  core: enabling horizontal scalability (reads)
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.585+0800 [INFO]  core: pre-seal teardown starting
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.585+0800 [INFO]  core: stopping raft active node
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.586+0800 [INFO]  core: pre-seal teardown complete
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.586+0800 [INFO]  core: post-unseal setup starting
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.587+0800 [INFO]  core: upgrading plugin information: plugins=[]
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.587+0800 [INFO]  core: successfully setup plugin catalog: plugin-directory=/var/lib/private/openbao/plugins
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.587+0800 [INFO]  core.oci-plugins: starting OCI plugin downloading
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.621+0800 [INFO]  core.oci-plugins: plugin is cached on disk, skipping download: plugin=secret-aws
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.646+0800 [INFO]  core.oci-plugins: plugin is cached on disk, skipping download: plugin=secret-consul
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.673+0800 [INFO]  core.oci-plugins: plugin is cached on disk, skipping download: plugin=secret-nomad
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.673+0800 [INFO]  core.oci-plugins: OCI plugin downloading completed
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.673+0800 [INFO]  core.oci-plugins: starting OCI plugin registration
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.674+0800 [INFO]  core.oci-plugins: OCI plugin registration completed
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.674+0800 [INFO]  core: reading transactional mount table
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.691+0800 [INFO]  secrets.consul.consul_58be8501.consul: configuring client automatic mTLS
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.713+0800 [INFO]  secrets.consul.consul_58be8501.consul.secret-consul-v0.1.0: configuring server automatic mTLS: timestamp="2026-04-30T19:48:02.712+0800"
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.752+0800 [INFO]  core: successfully mounted: type=consul version=v0.1.0 path=consul/ namespace="ID: root. Path: "
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.771+0800 [INFO]  secrets.aws.aws_374992be.aws: configuring client automatic mTLS
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.782+0800 [INFO]  secrets.aws.aws_374992be.aws.secret-aws-v0.3.0-beta20260326: configuring server automatic mTLS: timestamp="2026-04-30T19:48:02.782+0800"
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.814+0800 [INFO]  core: successfully mounted: type=aws version=v0.3.0-beta20260326 path=s3/ namespace="ID: root. Path: "
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.825+0800 [INFO]  secrets.nomad.nomad_37e1d595.nomad: configuring client automatic mTLS
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.834+0800 [INFO]  secrets.nomad.nomad_37e1d595.nomad.secret-nomad-v0.1.5: configuring server automatic mTLS: timestamp="2026-04-30T19:48:02.834+0800"
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.870+0800 [INFO]  core: successfully mounted: type=nomad version=v0.1.5 path=nomad/ namespace="ID: root. Path: "
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.871+0800 [INFO]  core: successfully mounted: type=system version="v2.5.2+builtin.bao" path=sys/ namespace="ID: root. Path: "
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.889+0800 [INFO]  core: successfully mounted: type=identity version="v2.5.2+builtin.bao" path=identity/ namespace="ID: root. Path: "
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.889+0800 [INFO]  core: successfully mounted: type=cubbyhole version="v2.5.2+builtin.bao" path=cubbyhole/ namespace="ID: root. Path: "
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.889+0800 [INFO]  core: reading transactional auth mount table
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.890+0800 [INFO]  core: successfully mounted: type=token version="v2.5.2+builtin.bao" path=token/ namespace="ID: root. Path: "
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.890+0800 [INFO]  rollback: Starting the rollback manager with 256 workers
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.890+0800 [INFO]  rollback: starting rollback manager
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.891+0800 [INFO]  core: skipping lease restoration - standby
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.891+0800 [INFO]  identity: entities restored
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.891+0800 [INFO]  identity: groups restored
Apr 30 19:48:02 bao[816]: 2026-04-30T19:48:02.905+0800 [INFO]  core: post-unseal setup complete
```
Thank you for your patience walking though this with me!
