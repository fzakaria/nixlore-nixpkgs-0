From: "rudenkornk" <rudenkornk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: add pkcs11 option for smartcard/TPM EAP-TLS
Date: Wed, 19 Aug 2026 21:53:56 +0000
Message-ID: <550650.c5348457049@nixpkgs.nixlore.dev>
In-Reply-To: <550650@nixpkgs.nixlore.dev>
References: <550650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550650#issuecomment-5348457049
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see the problem, why not just do that? Moreover, if set at build time it would also work for users that run wpa_supplicant manually.


That was actually my first working setup (as a private overlay), but the build-time defines behave worse than they look:

- The first problem is that `CONFIG_PKCS11_ENGINE_PATH`/`CONFIG_PKCS11_MODULE_PATH` macro do not add sane defaults, they remove the runtime option whatsoever,  which is a bit rough change to a once configurable tool.
- The baked path has to point somewhere.
  A libp11 store path couples the packages, so wpa_supplicant rebuilds on every libp11 change;
  `/run/current-system/sw/...` (what my overlay used) avoids the coupling but hardcodes NixOS system-environment layout into a generic package.
- `CONFIG_PKCS11_MODULE_PATH` additionally hardwires one module choice (tpm2? OpenSC?) for every user of the package.
  With https://github.com/NixOS/nixpkgs/pull/550646, the engine's own default already resolves through p11-kit, so no module path needs to be baked anywhere.

For completeess, the third option — generating `pkcs11_engine_path`/`pkcs11_module_path` into nixos.conf. 
I have tried as well, and it cannot cover the NetworkManager case, which shares this unit through `dbusControlled`:
Interfaces added over D-Bus get `wpa_config_alloc_empty()` because NM sends only Driver and Ifname in CreateInterface, so global options from any config file never reach them (verified with strace — the file is never even opened).
`OPENSSL_ENGINES` is the one mechanism covering both D-Bus-added and command-line-added interfaces, since it acts through OpenSSL's engine search rather than per-interface configuration.
