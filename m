From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/matter-server: Crash on startup
Date: Sat, 29 Aug 2026 09:32:20 +0000
Message-ID: <557643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557643
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When launching the matter-server service after 15d91b0af91b5d071781c328113e3e550efbbfae it fails to start stalling the service with this output:
```
(MainThread) ERROR [matter_server.server] Error doing task: Task exception was never retrieved
Traceback (most recent call last):
  File "/nix/store/25y383bc8kvy43a7fnydkccz8bz4yj1i-python3.14-aiorun-2025.1.1/lib/python3.14/site-packages/aiorun/__init__.py", line 223, in new_coro
    await coro
  File "/nix/store/8pxb3xfkbi2y0232rcjd3zwy8d8i01lh-python3.14-python-matter-server-8.1.2/lib/python3.14/site-packages/matter_server/server/server.py", line 176, in start
    await fetch_certificates(
    ...<3 lines>...
    )
  File "/nix/store/8pxb3xfkbi2y0232rcjd3zwy8d8i01lh-python3.14-python-matter-server-8.1.2/lib/python3.14/site-packages/matter_server/server/helpers/paa_certificates.py", line 226, in fetch_certificates
    fetch_count = await fetch_dcl_certificates(
                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    ...<3 lines>...
    )
    ^
  File "/nix/store/8pxb3xfkbi2y0232rcjd3zwy8d8i01lh-python3.14-python-matter-server-8.1.2/lib/python3.14/site-packages/matter_server/server/helpers/paa_certificates.py", line 132, in fetch_dcl_certificates
    if await write_paa_root_cert(
       ^^^^^^^^^^^^^^^^^^^^^^^^^^
    ...<4 lines>...
    ):
    ^
  File "/nix/store/8pxb3xfkbi2y0232rcjd3zwy8d8i01lh-python3.14-python-matter-server-8.1.2/lib/python3.14/site-packages/matter_server/server/helpers/paa_certificates.py", line 74, in write_paa_root_cert
    cert = x509.load_pem_x509_certificate(pem_certificate.encode())
ValueError: error parsing asn1 value: ParseError { kind: ExtraData, location: ["Certificate::tbs_cert", "TbsCertificate::signature_alg"] }
```
### Steps to reproduce

Set `services.matter-server.enable = true`
Rebuild
Examine journal log

### Expected behaviour

No failure on startup

### Screenshots

_No response_

### Relevant log output
```console
Aug 20 13:19:21 nixcloud systemd[1]: Started Matter Server.
Aug 20 13:19:35 nixcloud matter-server-start[1720]: 2026-08-20 13:19:35.027 (MainThread) INFO [matter_server.server.stack] Initializing CHIP/Matter Logging...
Aug 20 13:19:35 nixcloud matter-server-start[1720]: 2026-08-20 13:19:35.027 (MainThread) INFO [matter_server.server.stack] Initializing CHIP/Matter Controller Stack...
Aug 20 13:19:35 nixcloud matter-server-start[1720]: [1787231975.606433][1720:1720] CHIP:CTL: Setting attestation nonce to random value
Aug 20 13:19:35 nixcloud matter-server-start[1720]: [1787231975.618026][1720:1720] CHIP:CTL: Setting CSR nonce to random value
Aug 20 13:19:35 nixcloud matter-server-start[1720]: [1787231975.698546][1720:1720] CHIP:DL: ChipLinuxStorage::Init: Using KVS config file: /tmp/chip_kvs
Aug 20 13:19:35 nixcloud matter-server-start[1720]: [1787231975.711898][1720:1720] CHIP:DL: Wrote settings to /tmp/chip_kvs
Aug 20 13:19:35 nixcloud matter-server-start[1720]: [1787231975.712163][1720:1720] CHIP:DL: ChipLinuxStorage::Init: Using KVS config file: /data/chip_factory.ini
Aug 20 13:19:35 nixcloud matter-server-start[1720]: [1787231975.728423][1720:1720] CHIP:DL: ChipLinuxStorage::Init: Using KVS config file: /data/chip_config.ini
Aug 20 13:19:35 nixcloud matter-server-start[1720]: [1787231975.728863][1720:1720] CHIP:DL: ChipLinuxStorage::Init: Using KVS config file: /data/chip_counters.ini
Aug 20 13:19:35 nixcloud matter-server-start[1720]: [1787231975.741738][1720:1720] CHIP:DL: Wrote settings to /data/chip_counters.ini
Aug 20 13:19:35 nixcloud matter-server-start[1720]: [1787231975.741761][1720:1720] CHIP:DL: NVS set: chip-counters/reboot-count = 99 (0x63)
Aug 20 13:19:35 nixcloud matter-server-start[1720]: [1787231975.742045][1720:1720] CHIP:DL: Got Ethernet interface: eth0
Aug 20 13:19:35 nixcloud matter-server-start[1720]: [1787231975.742196][1720:1720] CHIP:DL: Found the primary Ethernet interface:eth0
Aug 20 13:19:35 nixcloud matter-server-start[1720]: [1787231975.742408][1720:1720] CHIP:DL: Failed to get WiFi interface
Aug 20 13:19:35 nixcloud matter-server-start[1720]: [1787231975.742414][1720:1720] CHIP:DL: Failed to reset WiFi statistic counts
Aug 20 13:19:35 nixcloud matter-server-start[1720]: [1787231975.742432][1720:1720] CHIP:PAF: WiFiPAF: WiFiPAFLayer::Init()
Aug 20 13:19:35 nixcloud matter-server-start[1720]: 2026-08-20 13:19:35.742 (MainThread) INFO [chip.storage] Initializing persistent storage from file: /var/lib/matter-server/chip.json
Aug 20 13:19:35 nixcloud matter-server-start[1720]: 2026-08-20 13:19:35.752 (MainThread) INFO [chip.storage] Loading configuration from /var/lib/matter-server/chip.json...
Aug 20 13:19:36 nixcloud matter-server-start[1720]: 2026-08-20 13:19:36.046 (MainThread) INFO [chip.CertificateAuthority] Loading certificate authorities from storage...
Aug 20 13:19:36 nixcloud matter-server-start[1720]: 2026-08-20 13:19:36.046 (MainThread) INFO [chip.CertificateAuthority] New CertificateAuthority at index 1
Aug 20 13:19:36 nixcloud matter-server-start[1720]: 2026-08-20 13:19:36.048 (MainThread) INFO [chip.CertificateAuthority] Loading fabric admins from storage...
Aug 20 13:19:36 nixcloud matter-server-start[1720]: 2026-08-20 13:19:36.048 (MainThread) INFO [chip.FabricAdmin] New FabricAdmin: FabricId: 0x0000000000000001, VendorId = 0x134B
Aug 20 13:19:36 nixcloud matter-server-start[1720]: 2026-08-20 13:19:36.048 (MainThread) INFO [matter_server.server.stack] CHIP Controller Stack initialized.
Aug 20 13:19:36 nixcloud matter-server-start[1720]: 2026-08-20 13:19:36.048 (MainThread) INFO [matter_server.server.server] Matter Server initialized
Aug 20 13:19:36 nixcloud matter-server-start[1720]: 2026-08-20 13:19:36.048 (MainThread) INFO [matter_server.server.server] Using 'None' as primary interface (for link-local addresses)
Aug 20 13:19:36 nixcloud matter-server-start[1720]: 2026-08-20 13:19:36.050 (MainThread) INFO [matter_server.server.server] Starting the Matter Server...
Aug 20 13:19:36 nixcloud matter-server-start[1720]: 2026-08-20 13:19:36.104 (MainThread) INFO [matter_server.server.helpers.paa_certificates] Fetching the latest PAA root certificates from DCL.
Aug 20 13:19:39 nixcloud matter-server-start[1720]: 2026-08-20 13:19:39.672 (MainThread) ERROR [matter_server.server] Error doing task: Task exception was never retrieved
Aug 20 13:19:39 nixcloud matter-server-start[1720]: Traceback (most recent call last):
Aug 20 13:19:39 nixcloud matter-server-start[1720]:   File "/nix/store/25y383bc8kvy43a7fnydkccz8bz4yj1i-python3.14-aiorun-2025.1.1/lib/python3.14/site-packages/aiorun/__init__.py", line 223, in new_coro
Aug 20 13:19:39 nixcloud matter-server-start[1720]:     await coro
Aug 20 13:19:39 nixcloud matter-server-start[1720]:   File "/nix/store/8pxb3xfkbi2y0232rcjd3zwy8d8i01lh-python3.14-python-matter-server-8.1.2/lib/python3.14/site-packages/matter_server/server/server.py", line 176, in start
Aug 20 13:19:39 nixcloud matter-server-start[1720]:     await fetch_certificates(
Aug 20 13:19:39 nixcloud matter-server-start[1720]:     ...<3 lines>...
Aug 20 13:19:39 nixcloud matter-server-start[1720]:     )
Aug 20 13:19:39 nixcloud matter-server-start[1720]:   File "/nix/store/8pxb3xfkbi2y0232rcjd3zwy8d8i01lh-python3.14-python-matter-server-8.1.2/lib/python3.14/site-packages/matter_server/server/helpers/paa_certificates.py", line 226, in fetch_certificates
Aug 20 13:19:39 nixcloud matter-server-start[1720]:     fetch_count = await fetch_dcl_certificates(
Aug 20 13:19:39 nixcloud matter-server-start[1720]:                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Aug 20 13:19:39 nixcloud matter-server-start[1720]:     ...<3 lines>...
Aug 20 13:19:39 nixcloud matter-server-start[1720]:     )
Aug 20 13:19:39 nixcloud matter-server-start[1720]:     ^
Aug 20 13:19:39 nixcloud matter-server-start[1720]:   File "/nix/store/8pxb3xfkbi2y0232rcjd3zwy8d8i01lh-python3.14-python-matter-server-8.1.2/lib/python3.14/site-packages/matter_server/server/helpers/paa_certificates.py", line 132, in fetch_dcl_certificates
Aug 20 13:19:39 nixcloud matter-server-start[1720]:     if await write_paa_root_cert(
Aug 20 13:19:39 nixcloud matter-server-start[1720]:        ^^^^^^^^^^^^^^^^^^^^^^^^^^
Aug 20 13:19:39 nixcloud matter-server-start[1720]:     ...<4 lines>...
Aug 20 13:19:39 nixcloud matter-server-start[1720]:     ):
Aug 20 13:19:39 nixcloud matter-server-start[1720]:     ^
Aug 20 13:19:39 nixcloud matter-server-start[1720]:   File "/nix/store/8pxb3xfkbi2y0232rcjd3zwy8d8i01lh-python3.14-python-matter-server-8.1.2/lib/python3.14/site-packages/matter_server/server/helpers/paa_certificates.py", line 74, in write_paa_root_cert
Aug 20 13:19:39 nixcloud matter-server-start[1720]:     cert = x509.load_pem_x509_certificate(pem_certificate.encode())
Aug 20 13:19:39 nixcloud matter-server-start[1720]: ValueError: error parsing asn1 value: ParseError { kind: ExtraData, location: ["Certificate::tbs_cert", "TbsCertificate::signature_alg"] }
Aug 29 09:07:18 nixcloud systemd[1]: Stopping Matter Server...
Aug 29 09:07:18 nixcloud matter-server-start[1720]: 2026-08-29 09:07:18.999 (MainThread) WARNING [aiorun] Stopping the loop
Aug 29 09:07:18 nixcloud matter-server-start[1720]: 2026-08-29 09:07:18.999 (MainThread) INFO [aiorun] Entering shutdown phase.
Aug 29 09:07:18 nixcloud matter-server-start[1720]: 2026-08-29 09:07:18.999 (MainThread) INFO [aiorun] Executing provided shutdown_callback.
Aug 29 09:07:18 nixcloud matter-server-start[1720]: 2026-08-29 09:07:18.999 (MainThread) INFO [matter_server.server.server] Stopping the Matter Server...
Aug 29 09:07:18 nixcloud matter-server-start[1720]: 2026-08-29 09:07:18.999 (MainThread) INFO [aiorun] Waiting for executor shutdown.
Aug 29 09:07:18 nixcloud matter-server-start[1720]: 2026-08-29 09:07:18.999 (MainThread) INFO [aiorun] Shutting down async generators
Aug 29 09:07:18 nixcloud matter-server-start[1720]: 2026-08-29 09:07:18.999 (MainThread) INFO [aiorun] Closing the loop.
Aug 29 09:07:19 nixcloud matter-server-start[1720]: 2026-08-29 09:07:18.999 (MainThread) INFO [aiorun] Leaving. Bye!
Aug 29 09:07:19 nixcloud matter-server-start[1720]: 2026-08-29 09:07:18.999 (MainThread) INFO [aiorun] Reraising unhandled exception
Aug 29 09:07:19 nixcloud matter-server-start[1720]: 2026-08-29 09:07:19.000 (MainThread) ERROR [root] Uncaught exception
Aug 29 09:07:19 nixcloud matter-server-start[1720]: Traceback (most recent call last):
Aug 29 09:07:19 nixcloud matter-server-start[1720]:   File "/nix/store/8pxb3xfkbi2y0232rcjd3zwy8d8i01lh-python3.14-python-matter-server-8.1.2/bin/.matter-server-wrapped", line 9, in <module>
Aug 29 09:07:19 nixcloud matter-server-start[1720]:     sys.exit(main())
Aug 29 09:07:19 nixcloud matter-server-start[1720]:              ~~~~^^
Aug 29 09:07:19 nixcloud matter-server-start[1720]:   File "/nix/store/8pxb3xfkbi2y0232rcjd3zwy8d8i01lh-python3.14-python-matter-server-8.1.2/lib/python3.14/site-packages/matter_server/server/__main__.py", line 239, in main
Aug 29 09:07:19 nixcloud matter-server-start[1720]:     run(server.start(), shutdown_callback=handle_stop)
Aug 29 09:07:19 nixcloud matter-server-start[1720]:     ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Aug 29 09:07:19 nixcloud matter-server-start[1720]:   File "/nix/store/25y383bc8kvy43a7fnydkccz8bz4yj1i-python3.14-aiorun-2025.1.1/lib/python3.14/site-packages/aiorun/__init__.py", line 374, in run
Aug 29 09:07:19 nixcloud matter-server-start[1720]:     raise pending_exception_to_raise
Aug 29 09:07:19 nixcloud matter-server-start[1720]:   File "/nix/store/25y383bc8kvy43a7fnydkccz8bz4yj1i-python3.14-aiorun-2025.1.1/lib/python3.14/site-packages/aiorun/__init__.py", line 274, in run
Aug 29 09:07:19 nixcloud matter-server-start[1720]:     loop.run_until_complete(shutdown_callback(loop))
Aug 29 09:07:19 nixcloud matter-server-start[1720]:     ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
Aug 29 09:07:19 nixcloud matter-server-start[1720]:   File "/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/asyncio/base_events.py", line 720, in run_until_complete
Aug 29 09:07:19 nixcloud matter-server-start[1720]:     return future.result()
Aug 29 09:07:19 nixcloud matter-server-start[1720]:            ~~~~~~~~~~~~~^^
Aug 29 09:07:19 nixcloud matter-server-start[1720]:   File "/nix/store/8pxb3xfkbi2y0232rcjd3zwy8d8i01lh-python3.14-python-matter-server-8.1.2/lib/python3.14/site-packages/matter_server/server/__main__.py", line 236, in handle_stop
Aug 29 09:07:19 nixcloud matter-server-start[1720]:     await server.stop()
Aug 29 09:07:19 nixcloud matter-server-start[1720]:   File "/nix/store/8pxb3xfkbi2y0232rcjd3zwy8d8i01lh-python3.14-python-matter-server-8.1.2/lib/python3.14/site-packages/matter_server/server/server.py", line 223, in stop
Aug 29 09:07:19 nixcloud matter-server-start[1720]:     raise RuntimeError("Server not started.")
Aug 29 09:07:19 nixcloud matter-server-start[1720]: RuntimeError: Server not started.
Aug 29 09:07:19 nixcloud systemd[1]: matter-server.service: Deactivated successfully.
Aug 29 09:07:19 nixcloud systemd[1]: Stopped Matter Server.
Aug 29 09:07:19 nixcloud systemd[1]: matter-server.service: Consumed 38.415s CPU time over 1w 1d 19h 47min 57.351s wall clock time, 97M memory peak, 2.3M read from disk.
Aug 29 09:07:19 nixcloud systemd[1]: Started Matter Server.
```
### Additional context

All configuration for this server can be seen at https://codeberg.org/Racci/nix-config/src/branch/master/hosts/server/nixcloud/home-assistant/connectivity.nix and its surrounding files.

I'm also noting that I'm not sure but it may be possible that this error only occurs on existing installs.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.13-6-pve, NixOS, 26.11 (Zokor), 26.11.20260818.0ae2bc1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /root/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/root/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/root/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/root/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/vnafrww9nnqb9y6p9m1nq5nmbafwm7db-lix-2.95.2/share`
 - nixpkgs: `/nix/store/wswvrdgsdx3zq9gy1mqnbqnvdh087bbn-source`

### Notify maintainers

@leonm1

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/557643
