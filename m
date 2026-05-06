From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: fix deps fetch by pinning go and providing hashes
Date: Wed, 06 May 2026 04:45:40 +0000
Message-ID: <512623.c4385162491@nixpkgs.nixlore.dev>
In-Reply-To: <512623@nixpkgs.nixlore.dev>
References: <512623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512623#issuecomment-4385162491
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`passthru.tests.pomerium` failed
```shell-session
vm-test-run-pomerium> pomerium: (finished: waiting for unit pomerium, in 11.36 seconds)
vm-test-run-pomerium> pomerium: waiting for TCP port 80 on localhost
vm-test-run-pomerium> pomerium # [   10.223659] systemd-vconsole-setup[1127]: Configuration of first virtual console was skipped, ignoring remaining ones.
vm-test-run-pomerium> pomerium # [   10.229296] systemd[1]: Finished Virtual Console Setup.
vm-test-run-pomerium> pomerium # [   10.232805] systemd[1]: Startup finished in 899ms (kernel) + 4.030s (initrd) + 5.301s (userspace) = 10.231s.
vm-test-run-pomerium> pomerium # [   10.492841] pomerium-start[1151]: Warning: syntax '-config' is deprecated, use '--config' instead
vm-test-run-pomerium> pomerium # [   10.514923] pomerium-start[1151]: {"level":"info","service":"all","config":"local","checksum":"9003685008b665a1","time":"2026-05-06T04:55:42Z","message":"config: updated config"}
vm-test-run-pomerium> pomerium # [   10.529773] pomerium-start[1151]: {"level":"info","envoy-version":"1.36.5+ef4d716a00ab24433380e118f7e3d2baf89c028157dc995a0eb3afbc8cb2a2e2","version":"v0.32.6-nixpkgs","time":"2026-05-06T04:55:42Z","message":"cmd/pomerium"}
vm-test-run-pomerium> pomerium # [   10.564771] pomerium-start[1151]: {"level":"info","service":"all","config":"databroker","checksum":"9003685008b665a1","time":"2026-05-06T04:55:42Z","message":"config: updated config"}
vm-test-run-pomerium> pomerium # [   10.631895] pomerium-start[1151]: {"level":"info","time":"2026-05-06T04:55:42Z","message":"sd_notify notifications disabled, no socket available"}
vm-test-run-pomerium> pomerium # [   10.741519] pomerium-start[1151]: {"level":"info","grpc-port":"46875","http-port":"32891","outbound-port":"33279","metrics-port":"39931","debug-port":"41829","health-addr":"127.0.0.1:28080","acme-tls-alpn-port":"35275","time":"2026-05-06T04:55:42Z","message":"server started"}
vm-test-run-pomerium> pomerium # [   10.792399] pomerium-start[1151]: {"level":"info","time":"2026-05-06T04:55:42Z","message":"enabled authenticate service"}
vm-test-run-pomerium> pomerium # [   10.873215] pomerium-start[1151]: {"level":"info","time":"2026-05-06T04:55:42Z","message":"enabled authorize service"}
vm-test-run-pomerium> pomerium # [   10.887326] pomerium-start[1151]: {"level":"info","component":"databroker-clustered-server","time":"2026-05-06T04:55:42Z","message":"disabling leader election"}
vm-test-run-pomerium> pomerium # [   10.890882] pomerium-start[1151]: {"level":"info","component":"databroker-clustered-server","time":"2026-05-06T04:55:42Z","message":"node is not part of a cluster"}
vm-test-run-pomerium> pomerium # [   10.896449] pomerium-start[1151]: {"level":"info","time":"2026-05-06T04:55:42Z","message":"enabled databroker service"}
vm-test-run-pomerium> pomerium # [   10.909848] pomerium-start[1151]: {"level":"info","time":"2026-05-06T04:55:42Z","message":"enabled proxy service"}
vm-test-run-pomerium> pomerium # [   10.946783] pomerium-start[1151]: {"level":"info","time":"2026-05-06T04:55:42Z","message":"initializing new in-memory store"}
vm-test-run-pomerium> pomerium # [   11.466543] pomerium-start[1151]: {"level":"error","service":"envoy","name":"config","time":"2026-05-06T04:55:43Z","message":"delta config for type.googleapis.com/envoy.config.listener.v3.Listener rejected: Error adding/updating listener(s) http-ingress: \\'pomerium.extensions.ssh.downstream_source_address\\' does not have an object factory\\n"}
vm-test-run-pomerium> pomerium # [   11.473395] pomerium-start[1151]: {"level":"error","service":"envoy","name":"config","time":"2026-05-06T04:55:43Z","message":"gRPC config for type.googleapis.com/envoy.config.listener.v3.Listener rejected: Error adding/updating listener(s) http-ingress: \\'pomerium.extensions.ssh.downstream_source_address\\' does not have an object factory\\n"}
vm-test-run-pomerium> pomerium # [   11.946321] pomerium-start[1151]: {"level":"info","record-type":"pomerium.io/DirectoryUser","record-count":0,"latest-record-version":0,"time":"2026-05-06T04:55:43Z","message":"storage/sync-querier: synced latest records"}
vm-test-run-pomerium> pomerium # [   11.956097] pomerium-start[1151]: {"level":"info","record-type":"type.googleapis.com/session.Session","record-count":0,"latest-record-version":0,"time":"2026-05-06T04:55:43Z","message":"storage/sync-querier: synced latest records"}
vm-test-run-pomerium> pomerium # [   11.960890] pomerium-start[1151]: {"level":"info","record-type":"type.googleapis.com/user.User","record-count":0,"latest-record-version":0,"time":"2026-05-06T04:55:43Z","message":"storage/sync-querier: synced latest records"}
vm-test-run-pomerium> pomerium # [   11.966521] pomerium-start[1151]: {"level":"info","record-type":"type.googleapis.com/user.ServiceAccount","record-count":0,"latest-record-version":0,"time":"2026-05-06T04:55:43Z","message":"storage/sync-querier: synced latest records"}
vm-test-run-pomerium> pomerium # [   11.971043] pomerium-start[1151]: {"level":"info","record-type":"pomerium.io/DirectoryGroup","record-count":0,"latest-record-version":0,"time":"2026-05-06T04:55:43Z","message":"storage/sync-querier: synced latest records"}
vm-test-run-pomerium> backend # [  903.913312] systemd[1]: Starting Cleanup of Temporary Directories...
vm-test-run-pomerium> backend # [  904.036299] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
vm-test-run-pomerium> backend # [  904.038470] systemd[1]: Finished Cleanup of Temporary Directories.
vm-test-run-pomerium> !!! Traceback (most recent call last):
vm-test-run-pomerium> !!!   File "<string>", line 5, in <module>
vm-test-run-pomerium> !!!     pomerium.wait_for_open_port(80)
vm-test-run-pomerium> !!!
vm-test-run-pomerium> !!! RequestedAssertionFailed: action timed out after 900.56 seconds (timeout=900)
vm-test-run-pomerium> cleanup
vm-test-run-pomerium> kill QemuMachine (pid 14)
vm-test-run-pomerium> backend # qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13)
vm-test-run-pomerium> kill QemuMachine (pid 48)
vm-test-run-pomerium> pomerium # qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13)
vm-test-run-pomerium> (finished: cleanup, in 0.30 seconds)
```
`passthru.tests.envoy` succeeded
```shell-session
┣━━━ Builds           │ Downloads       │ Host
┃        │ ✔ 45 │     │     │     │     │ localhost
┃        │      │     │     │ ↓ 6 │     │ https://cache.nixos.org
┗━ ∑ ⏵ 0 │ ✔ 45 │ ⏸ 1 │ ↓ 0 │ ↓ 6 │ ⏸ 0 │ Finished at 21:42:29 after 56s
```
`passthru.tests.deps-store-free` succeeded
```shell-session
djacu@argentite ~/d/n/nixpkgs (djacu/fix-envoy-deps-hash)> nom build .#envoy.passthru.tests.deps-store-free
this derivation will be built:
  /nix/store/sm9n98vrgwlb7qclv3i3dh84l0rhv1lq-envoy-1.36.5-deps-store-free-test.drv
envoy-1.36.5-deps-store-free-test> building '/nix/store/sm9n98vrgwlb7qclv3i3dh84l0rhv1lq-envoy-1.36.5-deps-store-free-test.drv'
envoy-1.36.5-deps-store-free-test> No match found.
┏━ Dependency Graph:
┃ ✔ envoy-1.36.5-deps-store-free-test ⏱ 1m28s
┣━━━ Builds
┗━ ∑ ⏵ 0 │ ✔ 1 │ ⏸ 0 │ Finished at 21:44:43 after 1m33s
djacu@argentite ~/d/n/nixpkgs (djacu/fix-envoy-deps-hash)>
```
