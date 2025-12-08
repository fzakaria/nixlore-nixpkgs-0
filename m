From: "oliverpool" <oliverpool@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/security.tpm2: cannot use TPM for ssh login /var/lib/tpm2-tss/keystore/policy not found
Date: Mon, 08 Dec 2025 18:49:37 +0000
Message-ID: <468033.c3628551366@nixpkgs.nixlore.dev>
In-Reply-To: <468033@nixpkgs.nixlore.dev>
References: <468033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468033#issuecomment-3628551366
X-GitHub-Login: oliverpool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case `WARNING: FAPI backend was not initialized.` was already present in 25.05 (but the ssh tpm2 worked fine).

some manual command I tried
## 25.11

After manually creating the missing folder, I get:
```
WARNING:fapi:src/tss2-fapi/api/Fapi_List.c:228:Fapi_List_Finish() Profile of path not provisioned: /HS/SRK
ERROR:fapi:src/tss2-fapi/api/Fapi_List.c:81:Fapi_List() ErrorCode (0x00060034) Entities_List
WARNING: Listing FAPI token objects failed: "fapi:Provisioning was not executed."
Please see https://github.com/tpm2-software/tpm2-pkcs11/blob/1.9.2/docs/FAPI.md for more details
WARNING: Getting tokens from fapi backend failed.
```
Trying `nix-shell -p tpm2-tools --run "tss2_provision"` (`abrmd` not enabled) fails:
```
** (process:9428): WARNING **: 19:11:58.725: Failed to create connection with service: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name com.intel.tss2.Tabrmd was not provided by any .service files
ERROR:tcti:src/tss2-tcti/tctildr-dl.c:159:tcti_from_file() Could not initialize TCTI file: libtss2-tcti-tabrmd.so.0
Fapi_Provision(0x60025) - fapi:No certificate
```
Still failing after enabling `abrmd`:
```
Fapi_Provision(0x60025) - fapi:No certificate
```
## 25.05

`TSS2_LOG="" ssh -v git@github.com`
```
debug1: Connection established.
WARNING:fapi:src/tss2-fapi/ifapi_io.c:339:ifapi_io_check_create_dir() Directory /nix/store/494s5jn4yvbmfynk3k6qmkvmlv3b5v2v-tpm2-tss-4.1.3/var/lib/tpm2-tss/system/keystore/policy does not exist, creating
ERROR:fapi:src/tss2-fapi/ifapi_helpers.c:1055:create_dirs() mkdir not possible: -1 /nix/store/494s5jn4yvbmfynk3k6qmkvmlv3b5v2v-tpm2-tss-4.1.3/var/lib/tpm2-tss/system/keystore/policy
ERROR:fapi:src/tss2-fapi/ifapi_helpers.c:1082:ifapi_create_dirs() ErrorCode (0x0006000b) Create directories for /nix/store/494s5jn4yvbmfynk3k6qmkvmlv3b5v2v-tpm2-tss-4.1.3/var/lib/tpm2-tss/system/keystore/policy
ERROR:fapi:src/tss2-fapi/ifapi_io.c:342:ifapi_io_check_create_dir() ErrorCode (0x0006000b) Directory /nix/store/494s5jn4yvbmfynk3k6qmkvmlv3b5v2v-tpm2-tss-4.1.3/var/lib/tpm2-tss/system/keystore/policy can't be created.
ERROR:fapi:src/tss2-fapi/ifapi_policy_store.c:115:ifapi_policy_store_initialize() ErrorCode (0x0006000b) Policy directory /nix/store/494s5jn4yvbmfynk3k6qmkvmlv3b5v2v-tpm2-tss-4.1.3/var/lib/tpm2-tss/system/keystore/policy can't be created.
ERROR:fapi:src/tss2-fapi/api/Fapi_Initialize.c:218:Fapi_Initialize_Finish() ErrorCode (0x0006000b) Keystore could not be initialized.
WARNING: Listing FAPI token objects failed: "fapi:A parameter has a bad value"
Please see https://github.com/tpm2-software/tpm2-pkcs11/blob/1.9.2/docs/FAPI.md for more details
WARNING: FAPI backend was not initialized.
debug1: provider /run/current-system/sw/lib/libtpm2_pkcs11.so: manufacturerID <tpm2-software.github.io> cryptokiVersion 2.40 libraryDescription <TPM2.0 Cryptoki> libraryVersion 1.9
debug1: provider /run/current-system/sw/lib/libtpm2_pkcs11.so slot 0: label <ssh> manufacturerID <Intel> model <MTL> serial <0000000000000000> flags 0x40d
debug1: have 1 keys
debug1: have 2 keys
```
and it works

## Diff of `TSS2_LOG="" ssh -v git@github.com` (working red: 25.05, failing green: 25.11)
```diff
1c1
< debug1: OpenSSH_10.0p2, OpenSSL 3.4.3 30 Sep 2025
---
> debug1: OpenSSH_10.2p1, OpenSSL 3.6.0 1 Oct 2025
5,6c5,6
< debug1: /etc/ssh/ssh_config line 5: Applying options for *
< debug1: Reading configuration data /nix/store/kiplbb6yv7rmjf21hf9ky01b9kmgmnqn-systemd-257.10/lib/systemd/ssh_config.d/20-systemd-ssh-proxy.conf
---
> debug1: /etc/ssh/ssh_config line 2: Applying options for *
> debug1: Reading configuration data /nix/store/zf8qy81dsw1vqwgh9p9n2h40s1k0g2l1-systemd-258.2/lib/systemd/ssh_config.d/20-systemd-ssh-proxy.conf
10,14c10,18
< WARNING:fapi:src/tss2-fapi/ifapi_io.c:339:ifapi_io_check_create_dir() Directory /nix/store/494s5jn4yvbmfynk3k6qmkvmlv3b5v2v-tpm2-tss-4.1.3/var/lib/tpm2-tss/system/keystore/policy does not exist, creating
< ERROR:fapi:src/tss2-fapi/ifapi_helpers.c:1055:create_dirs() mkdir not possible: -1 /nix/store/494s5jn4yvbmfynk3k6qmkvmlv3b5v2v-tpm2-tss-4.1.3/var/lib/tpm2-tss/system/keystore/policy
< ERROR:fapi:src/tss2-fapi/ifapi_helpers.c:1082:ifapi_create_dirs() ErrorCode (0x0006000b) Create directories for /nix/store/494s5jn4yvbmfynk3k6qmkvmlv3b5v2v-tpm2-tss-4.1.3/var/lib/tpm2-tss/system/keystore/policy
< ERROR:fapi:src/tss2-fapi/ifapi_io.c:342:ifapi_io_check_create_dir() ErrorCode (0x0006000b) Directory /nix/store/494s5jn4yvbmfynk3k6qmkvmlv3b5v2v-tpm2-tss-4.1.3/var/lib/tpm2-tss/system/keystore/policy can't be created.
< ERROR:fapi:src/tss2-fapi/ifapi_policy_store.c:115:ifapi_policy_store_initialize() ErrorCode (0x0006000b) Policy directory /nix/store/494s5jn4yvbmfynk3k6qmkvmlv3b5v2v-tpm2-tss-4.1.3/var/lib/tpm2-tss/system/keystore/policy can't be created.
---
> debug1: pkcs11_start_helper: starting /nix/store/hpvsf3db2q0ij33aw31n953gdkhlmwrg-openssh-10.2p1/libexec/ssh-pkcs11-helper -vvv
> debug3: pkcs11_init: called, interactive = 0
> debug1: process_add
> debug3: process_add: add /run/current-system/sw/lib/libtpm2_pkcs11.so
> WARNING:fapi:src/tss2-fapi/ifapi_io.c:339:ifapi_io_check_create_dir() Directory /var/lib/tpm2-tss/keystore/policy does not exist, creating
> ERROR:fapi:src/tss2-fapi/ifapi_helpers.c:1055:create_dirs() mkdir not possible: -1 /var/lib/tpm2-tss/keystore/policy
> ERROR:fapi:src/tss2-fapi/ifapi_helpers.c:1082:ifapi_create_dirs() ErrorCode (0x0006000b) Create directories for /var/lib/tpm2-tss/keystore/policy
> ERROR:fapi:src/tss2-fapi/ifapi_io.c:342:ifapi_io_check_create_dir() ErrorCode (0x0006000b) Directory /var/lib/tpm2-tss/keystore/policy can't be created.
> ERROR:fapi:src/tss2-fapi/ifapi_policy_store.c:115:ifapi_policy_store_initialize() ErrorCode (0x0006000b) Policy directory /var/lib/tpm2-tss/keystore/policy can't be created.
21,22c25,32
< debug1: have 1 keys
< debug1: have 2 keys
---
> pin required
> debug2: pkcs11_register_provider: ignoring uninitialised token in provider /run/current-system/sw/lib/libtpm2_pkcs11.so slot 1
> debug1: pkcs11_provider_finalize: provider "/run/current-system/sw/lib/libtpm2_pkcs11.so" refcount 1 valid 1
> debug1: pkcs11_provider_unref: provider "/run/current-system/sw/lib/libtpm2_pkcs11.so" refcount 1
> debug1: pkcs11_add_provider: provider /run/current-system/sw/lib/libtpm2_pkcs11.so returned no keys
> debug1: pkcs11_add_provider: no keys; terminate helper
> debug1: read eof
> debug1: no pubkey loaded from /home/olivier/.ssh/id_rsa
24c34,35
< debug1: identity file /home/olivier/.ssh/id_rsa-cert type -1
---
> debug1: no identity pubkey loaded from /home/olivier/.ssh/id_rsa
> debug1: no pubkey loaded from /home/olivier/.ssh/id_ecdsa
26c37,38
< debug1: identity file /home/olivier/.ssh/id_ecdsa-cert type -1
---
> debug1: no identity pubkey loaded from /home/olivier/.ssh/id_ecdsa
> debug1: no pubkey loaded from /home/olivier/.ssh/id_ecdsa_sk
28c40,41
< debug1: identity file /home/olivier/.ssh/id_ecdsa_sk-cert type -1
---
> debug1: no identity pubkey loaded from /home/olivier/.ssh/id_ecdsa_sk
> debug1: no pubkey loaded from /home/olivier/.ssh/id_ed25519
30c43,44
< debug1: identity file /home/olivier/.ssh/id_ed25519-cert type -1
---
> debug1: no identity pubkey loaded from /home/olivier/.ssh/id_ed25519
> debug1: no pubkey loaded from /home/olivier/.ssh/id_ed25519_sk
32,35c46,47
< debug1: identity file /home/olivier/.ssh/id_ed25519_sk-cert type -1
< debug1: identity file /home/olivier/.ssh/id_xmss type -1
< debug1: identity file /home/olivier/.ssh/id_xmss-cert type -1
< debug1: Local version string SSH-2.0-OpenSSH_10.0
---
> debug1: no identity pubkey loaded from /home/olivier/.ssh/id_ed25519_sk
> debug1: Local version string SSH-2.0-OpenSSH_10.2
39d50
< debug1: pkcs11_k11_free: parent 0x55583f65ae20 ptr (nil) idx 1
51d61
< debug1: pkcs11_k11_free: parent 0x55583f65ca70 ptr (nil) idx 1
65,66d74
< debug1: Will attempt key:  ECDSA SHA256:d4hBJ4MBqgB/yuFobipsXCPI/QjeYBnF7Y51G4Kzjj8 token
< debug1: Will attempt key:  ECDSA SHA256:J23N6jNhgytsJj9/UnYcLEljRkWqY1VyDOt3tIbAXHA token
72,113c80,86
< debug1: Will attempt key: /home/olivier/.ssh/id_xmss
< debug1: Offering public key:  ECDSA SHA256:d4hBJ4MBqgB/yuFobipsXCPI/QjeYBnF7Y51G4Kzjj8 token
< debug1: Server accepts key:  ECDSA SHA256:d4hBJ4MBqgB/yuFobipsXCPI/QjeYBnF7Y51G4Kzjj8 token
< Enter PIN for 'ssh':
< debug1: pkcs11_check_obj_bool_attrib: provider "/run/current-system/sw/lib/libtpm2_pkcs11.so" slot 0 object 1: attrib 514 = 0
< debug1: pkcs11_k11_free: parent 0x55583f69c4f0 ptr (nil) idx 1
< debug1: pkcs11_k11_free: parent 0x55583f65ca70 ptr (nil) idx 1
< debug1: pkcs11_k11_free: parent 0x55583f6592f0 ptr 0x55583f650920 idx 1
< debug1: pkcs11_provider_unref: provider "/run/current-system/sw/lib/libtpm2_pkcs11.so" refcount 3
< debug1: pkcs11_k11_free: parent 0x55583f652110 ptr 0x55583f659790 idx 1
< debug1: pkcs11_provider_unref: provider "/run/current-system/sw/lib/libtpm2_pkcs11.so" refcount 2
< Authenticated to github.com ([140.82.121.3]:22) using "publickey".
< debug1: check provider "/run/current-system/sw/lib/libtpm2_pkcs11.so"
< debug1: pkcs11_provider_finalize: provider "/run/current-system/sw/lib/libtpm2_pkcs11.so" refcount 1 valid 1
< debug1: pkcs11_provider_unref: provider "/run/current-system/sw/lib/libtpm2_pkcs11.so" refcount 1
< debug1: channel 0: new session [client-session] (inactive timeout: 0)
< debug1: Entering interactive session.
< debug1: pledge: filesystem
< debug1: client_input_global_request: rtype hostkeys-00@openssh.com want_reply 0
< debug1: client_input_hostkeys: searching /home/olivier/.ssh/known_hosts for github.com / (none)
< debug1: pkcs11_k11_free: parent 0x55583f674cb0 ptr (nil) idx 1
< debug1: pkcs11_k11_free: parent 0x55583f674cb0 ptr (nil) idx 1
< debug1: pkcs11_k11_free: parent 0x55583f674cb0 ptr (nil) idx 1
< debug1: pkcs11_k11_free: parent 0x55583f674cb0 ptr (nil) idx 1
< debug1: pkcs11_k11_free: parent 0x55583f674cb0 ptr (nil) idx 1
< debug1: pkcs11_k11_free: parent 0x55583f674cb0 ptr (nil) idx 1
< debug1: pkcs11_k11_free: parent 0x55583f674cb0 ptr (nil) idx 1
< debug1: pkcs11_k11_free: parent 0x55583f674cb0 ptr (nil) idx 1
< debug1: pkcs11_k11_free: parent 0x55583f674cb0 ptr (nil) idx 1
< debug1: pkcs11_k11_free: parent 0x55583f674cb0 ptr (nil) idx 1
< debug1: pkcs11_k11_free: parent 0x55583f674cb0 ptr (nil) idx 1
< debug1: pkcs11_k11_free: parent 0x55583f674cb0 ptr (nil) idx 1
< debug1: client_input_hostkeys: no new or deprecated keys from server
< debug1: pkcs11_k11_free: parent 0x55583f69c740 ptr (nil) idx 1
< PTY allocation request failed on channel 0
< debug1: client_input_channel_req: channel 0 rtype exit-status reply 0
< Hi oliverpool! You've successfully authenticated, but GitHub does not provide shell access.
< debug1: channel 0: free: client-session, nchannels 1
< Connection to github.com closed.
< Transferred: sent 3868, received 3820 bytes, in 0.2 seconds
< Bytes per second: sent 19755.2, received 19510.0
< debug1: Exit status 1
---
> debug1: Trying private key: /home/olivier/.ssh/id_rsa
> debug1: Trying private key: /home/olivier/.ssh/id_ecdsa
> debug1: Trying private key: /home/olivier/.ssh/id_ecdsa_sk
> debug1: Trying private key: /home/olivier/.ssh/id_ed25519
> debug1: Trying private key: /home/olivier/.ssh/id_ed25519_sk
> debug1: No more authentication methods to try.
> git@github.com: Permission denied (publickey).
```
The following lines from 25.11 seem suspicious:
```
debug1: provider /run/current-system/sw/lib/libtpm2_pkcs11.so slot 0: label <ssh> manufacturerID <Intel> model <MTL> serial <0000000000000000> flags 0x40d
pin required
debug2: pkcs11_register_provider: ignoring uninitialised token in provider /run/current-system/sw/lib/libtpm2_pkcs11.so slot 1
debug1: pkcs11_provider_finalize: provider "/run/current-system/sw/lib/libtpm2_pkcs11.so" refcount 1 valid 1
debug1: pkcs11_provider_unref: provider "/run/current-system/sw/lib/libtpm2_pkcs11.so" refcount 1
debug1: pkcs11_add_provider: provider /run/current-system/sw/lib/libtpm2_pkcs11.so returned no keys
debug1: pkcs11_add_provider: no keys; terminate helper
debug1: read eof
```
same lines for 25.05
```
debug1: provider /run/current-system/sw/lib/libtpm2_pkcs11.so slot 0: label <ssh> manufacturerID <Intel> model <MTL> serial <0000000000000000> flags 0x40d
debug1: have 1 keys
debug1: have 2 keys
```
Maybe the issue is related to openssh instead?
