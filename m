From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openbao: declarative plugin does not work well with NixOS
Date: Wed, 29 Apr 2026 12:14:10 +0000
Message-ID: <513847.c4343546582@nixpkgs.nixlore.dev>
In-Reply-To: <513847@nixpkgs.nixlore.dev>
References: <513847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513847#issuecomment-4343546582
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we still need a patch to allow OCI plugins to live in `/var/lib/private/openbao` because of `DynamicUser`.
```
Apr 29 20:06:15 <node-a> bao[1152]: 2026-04-29T20:06:15.506+0800 [INFO]  core: security barrier not initialized
Apr 29 20:06:15 <node-a> bao[1152]: 2026-04-29T20:06:15.506+0800 [INFO]  core: acquired HA initialization lock
Apr 29 20:06:15 <node-a> bao[1152]: 2026-04-29T20:06:15.507+0800 [ERROR] core: failed to get raft challenge: leader_addr=https://<node-b>:8200 error="error during raft bootstrap init call: Put \"https://<node-a>:8200/v1/sys/storage/raft/bootstrap/challenge\": dial tcp <node-b>:8200: connect: connection refused"
Apr 29 20:06:15 <node-a> bao[1152]: 2026-04-29T20:06:15.512+0800 [INFO]  core: security barrier initialized: stored=1 shares=3 threshold=3
Apr 29 20:06:15 <node-a> bao[1152]: 2026-04-29T20:06:15.525+0800 [INFO]  core: post-unseal setup starting
Apr 29 20:06:15 <node-a> bao[1152]: 2026-04-29T20:06:15.527+0800 [INFO]  core: loaded wrapping token key
Apr 29 20:06:15 <node-a> bao[1152]: 2026-04-29T20:06:15.527+0800 [INFO]  core: upgrading plugin information: plugins=[]
Apr 29 20:06:15 <node-a> bao[1152]: 2026-04-29T20:06:15.527+0800 [INFO]  core: successfully setup plugin catalog: plugin-directory=/var/lib/openbao/plugins
Apr 29 20:06:15 <node-a> bao[1152]: 2026-04-29T20:06:15.527+0800 [INFO]  core.oci-plugins: starting OCI plugin downloading
Apr 29 20:06:15 <node-a> bao[1152]: 2026-04-29T20:06:15.527+0800 [INFO]  core.oci-plugins: downloading plugin from OCI registry: plugin=secret-aws url=ghcr.io/openbao/openbao-plugin-secrets-aws:v0.3.0-beta20260326
Apr 29 20:06:15 <node-a> bao[1152]: 2026-04-29T20:06:15.559+0800 [ERROR] core: failed to get raft challenge: leader_addr=https://<node-c>:8200 error="error during raft bootstrap init call: Put \"https://<node-c>:8200/v1/sys/storage/raft/bootstrap/challenge\": dial tcp <node-c>:8200: connect: connection refused"
Apr 29 20:06:17 <node-a> bao[1152]: 2026-04-29T20:06:17.327+0800 [INFO]  core.oci-plugins: found plugin binary in OCI image: plugin=secret-aws entry=openbao-plugin-secrets-aws size=24834232
Apr 29 20:06:17 <node-a> bao[1152]: 2026-04-29T20:06:17.840+0800 [INFO]  core.oci-plugins: successfully downloaded and validated plugin: plugin=secret-aws cached_path=/var/lib/openbao/plugins/.oci-cache/secret-aws/9aaa8f25/openbao-plugin-secrets-aws symlink_path=/var/lib/openbao/plugins/secret-aws-v0.3.0-beta20260326 hash=9aaa8f2597f1bfa98a727a6230d9c7f62f096e1d25607fab3a9f9cc8ce48af7a
Apr 29 20:06:17 <node-a> bao[1152]: 2026-04-29T20:06:17.840+0800 [INFO]  core.oci-plugins: downloading plugin from OCI registry: plugin=secret-consul url=ghcr.io/openbao/openbao-plugin-secrets-consul:v0.1.0
Apr 29 20:06:19 <node-a> bao[1152]: 2026-04-29T20:06:19.357+0800 [INFO]  core.oci-plugins: found plugin binary in OCI image: plugin=secret-consul entry=openbao-plugin-secrets-consul size=16474296
Apr 29 20:06:19 <node-a> bao[1152]: 2026-04-29T20:06:19.685+0800 [INFO]  core.oci-plugins: successfully downloaded and validated plugin: plugin=secret-consul cached_path=/var/lib/openbao/plugins/.oci-cache/secret-consul/5c5f662a/openbao-plugin-secrets-consul symlink_path=/var/lib/openbao/plugins/secret-consul-v0.1.0 hash=5c5f662a7192aad87de37b82b7479c7b6e19d99ef021e8b80ce4d423a5fc8af1
Apr 29 20:06:19 <node-a> bao[1152]: 2026-04-29T20:06:19.685+0800 [INFO]  core.oci-plugins: downloading plugin from OCI registry: plugin=secret-nomad url=ghcr.io/openbao/openbao-plugin-secrets-nomad:v0.1.5
Apr 29 20:06:21 <node-a> bao[1152]: 2026-04-29T20:06:21.278+0800 [INFO]  core.oci-plugins: found plugin binary in OCI image: plugin=secret-nomad entry=openbao-plugin-secrets-nomad size=16494776
Apr 29 20:06:21 <node-a> bao[1152]: 2026-04-29T20:06:21.531+0800 [INFO]  core.oci-plugins: successfully downloaded and validated plugin: plugin=secret-nomad cached_path=/var/lib/openbao/plugins/.oci-cache/secret-nomad/a5df5663/openbao-plugin-secrets-nomad symlink_path=/var/lib/openbao/plugins/secret-nomad-v0.1.5 hash=a5df5663520e40bc1d0a6ed5a52e5bb2eab7c2de165f4cc9a0a2fce6604eae09
Apr 29 20:06:21 <node-a> bao[1152]: 2026-04-29T20:06:21.531+0800 [INFO]  core.oci-plugins: OCI plugin downloading completed
Apr 29 20:06:21 <node-a> bao[1152]: 2026-04-29T20:06:21.531+0800 [INFO]  core.oci-plugins: starting OCI plugin registration
Apr 29 20:06:21 <node-a> bao[1152]: 2026-04-29T20:06:21.532+0800 [INFO]  core: registering new declarative plugin: name=aws type=secret version=v0.3.0-beta20260326 sha256=9aaa8f2597f1bfa98a727a6230d9c7f62f096e1d25607fab3a9f9cc8ce48af7a
Apr 29 20:06:21 <node-a> bao[1152]: 2026-04-29T20:06:21.532+0800 [INFO]  core.oci-plugins: OCI plugin registration completed
Apr 29 20:06:21 <node-a> bao[1152]: 2026-04-29T20:06:21.532+0800 [INFO]  core: pre-seal teardown starting
Apr 29 20:06:21 <node-a> bao[1152]: 2026-04-29T20:06:21.532+0800 [INFO]  core: stopping raft active node
Apr 29 20:06:21 <node-a> bao[1152]: 2026-04-29T20:06:21.533+0800 [INFO]  core: pre-seal teardown complete
Apr 29 20:06:21 <node-a> bao[1152]: 2026-04-29T20:06:21.533+0800 [ERROR] core: post-unseal setup failed during init: error="failed to register OCI plugins: [plugin 0 (name: aws / type: secret)]: failed to register new plugin: cannot execute files outside of configured plugin directory"
Apr 29 20:06:21 <node-a> bao[1152]: 2026-04-29T20:06:21.533+0800 [ERROR] core: failed to unlock initialization lock: error="cannot find peer"
```
