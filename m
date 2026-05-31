From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/programs/ssh: unable to use libykcs11.so or opensc-pkcs11.so since NixOS 26.05
Date: Sun, 31 May 2026 21:39:07 +0000
Message-ID: <526515.c4588177771@nixpkgs.nixlore.dev>
In-Reply-To: <526515@nixpkgs.nixlore.dev>
References: <526515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526515#issuecomment-4588177771
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that the same configuration works fine on NixOS 25.11, here are the logs:
```
debug1: OpenSSH_10.3p1, OpenSSL 3.6.2 7 Apr 2026
[...]
debug1: provider /nix/store/kcyhlxsysvchkvpy02iqb14lrjy9sjvk-opensc-0.27.1/lib/opensc-pkcs11.so: manufacturerID <OpenSC Project> cryptokiVersion 2.20 libraryDescription <OpenSC smartcard framework> libraryVersion 0.27
debug1: provider /nix/store/kcyhlxsysvchkvpy02iqb14lrjy9sjvk-opensc-0.27.1/lib/opensc-pkcs11.so slot 0: label <SSH> manufacturerID <piv_II> model <PKCS#15 emulated> serial <redacted> flags 0x40d
debug1: pkcs11_record_key: ECDSA key: provider /nix/store/kcyhlxsysvchkvpy02iqb14lrjy9sjvk-opensc-0.27.1/lib/opensc-pkcs11.so slot 0 keyid 01
debug1: have 1 keys
debug1: pkcs11_record_key: ECDSA key: provider /nix/store/kcyhlxsysvchkvpy02iqb14lrjy9sjvk-opensc-0.27.1/lib/opensc-pkcs11.so slot 0 keyid 01
debug1: pkcs11_record_key: Already seen this key at provider /nix/store/kcyhlxsysvchkvpy02iqb14lrjy9sjvk-opensc-0.27.1/lib/opensc-pkcs11.so slot 0 keyid 01
debug1: pkcs11_fetch_certs: failed to fetch key
debug1: no pubkey loaded from /home/erdnaxe/.ssh/id_rsa
[...]
debug1: Will attempt key: PIV AUTH pubkey ECDSA SHA256:redacted token
debug1: Will attempt key: /home/erdnaxe/.ssh/id_rsa 
debug1: Will attempt key: /home/erdnaxe/.ssh/id_ecdsa 
debug1: Will attempt key: /home/erdnaxe/.ssh/id_ecdsa_sk 
debug1: Will attempt key: /home/erdnaxe/.ssh/id_ed25519
debug1: Will attempt key: /home/erdnaxe/.ssh/id_ed25519
debug1: Will attempt key: /home/erdnaxe/.ssh/id_ed25519_sk 
debug1: Offering public key: PIV AUTH pubkey ECDSA SHA256:redacted token
debug1: Server accepts key: PIV AUTH pubkey ECDSA SHA256:redacted token
debug1: read_passphrase: requested to askpass
debug1: pkcs11_check_obj_bool_attrib: provider "/nix/store/kcyhlxsysvchkvpy02iqb14lrjy9sjvk-opensc-0.27.1/lib/opensc-pkcs11.so" slot 0 object [...]: attrib 514 = 0
Authenticated to 192.168.1.2 ([192.168.1.2]:22) using "publickey".
debug1: check provider "/nix/store/kcyhlxsysvchkvpy02iqb14lrjy9sjvk-opensc-0.27.1/lib/opensc-pkcs11.so"
debug1: pkcs11_provider_finalize: provider "/nix/store/kcyhlxsysvchkvpy02iqb14lrjy9sjvk-opensc-0.27.1/lib/opensc-pkcs11.so" refcount 2 valid 1
debug1: pkcs11_provider_unref: provider "/nix/store/kcyhlxsysvchkvpy02iqb14lrjy9sjvk-opensc-0.27.1/lib/opensc-pkcs11.so" refcount 2
debug1: channel 0: new session [client-session] (inactive timeout: 0)
debug1: Requesting no-more-sessions@openssh.com
debug1: Entering interactive session.
[...]
Last login: Mon May 31 ...
```
The logs differ from `Offering public key` line.
