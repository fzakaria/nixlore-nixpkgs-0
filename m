From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitrokey: relax hidapi python dep to fix build
Date: Mon, 15 Dec 2025 05:03:32 +0000
Message-ID: <470692.c3652986943@nixpkgs.nixlore.dev>
In-Reply-To: <470692@nixpkgs.nixlore.dev>
References: <470692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470692#issuecomment-3652986943
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470692`
Commit: [`d65d092d2f439b00fdbaa9cce5756e16fe62a492`](https://github.com/NixOS/nixpkgs/commit/d65d092d2f439b00fdbaa9cce5756e16fe62a492) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d65d092d2f439b00fdbaa9cce5756e16fe62a492..pull/470692/head))
Merge: [`3a1a3976bd94ae38f32910682b8612135113ac76`](https://github.com/NixOS/nixpkgs/commit/3a1a3976bd94ae38f32910682b8612135113ac76)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/20220881138

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nitrokey-fido2-firmware

  :white_check_mark: 10 packages built:

- nitrokey-app2
- nitrokey-app2.dist
- pynitrokey (python313Packages.pynitrokey)
- pynitrokey.dist (python313Packages.pynitrokey.dist)
- python312Packages.nitrokey
- python312Packages.nitrokey.dist
- python312Packages.pynitrokey
- python312Packages.pynitrokey.dist
- python313Packages.nitrokey
- python313Packages.nitrokey.dist

---

Error logs: `x86_64-linux`

nitrokey-fido2-firmware
<pre>src/memory_layout.h:16:2: warning: #warning Setting pages to 128 [-Wcpp]
writer.c:(.text._write_r+0x10): warning: _write is not implemented and will always fail

grep -F &#x27;#warning&#x27; build-*.log | grep -v &quot;warning:&quot; | sort -u
   13 | #warning &quot;Using production bootloader key&quot;
   16 | #warning Setting pages to 128
   22 | #warning &quot;Selecting prod bootloader key for pages==128&quot;
   48 |           #warning &quot;ROP==2 enabled&quot;

mkdir -p release/
rm release/*
rm: cannot remove &#x27;release/*&#x27;: No such file or directory
make: [Makefile:95: release-buildv] Error 1 (ignored)
nitropy fido2 util mergehex --attestation-key &quot;8611a1acd28d9dd41fbb5047c030818d5d4d7328baf87bf8141f70d396f2ae14&quot; --attestation-cert &quot;../../keys/attestation/device_cert.der&quot; --lock --pages 128 solo.hex bootloader.hex all.hex
Command line tool to interact with Nitrokey devices 0.11.2
Usage: nitropy fido2 util [OPTIONS] COMMAND [ARGS]...
Try &#x27;nitropy fido2 util -h&#x27; for help.

Error: No such command &#x27;mergehex&#x27;.
make: *** [Makefile:96: release-buildv] Error 2</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nitrokey-fido2-firmware

  :white_check_mark: 10 packages built:

- nitrokey-app2
- nitrokey-app2.dist
- pynitrokey (python313Packages.pynitrokey)
- pynitrokey.dist (python313Packages.pynitrokey.dist)
- python312Packages.nitrokey
- python312Packages.nitrokey.dist
- python312Packages.pynitrokey
- python312Packages.pynitrokey.dist
- python313Packages.nitrokey
- python313Packages.nitrokey.dist

---

Error logs: `aarch64-linux`

nitrokey-fido2-firmware
<pre>src/memory_layout.h:16:2: warning: #warning Setting pages to 128 [-Wcpp]
writer.c:(.text._write_r+0x10): warning: _write is not implemented and will always fail

grep -F &#x27;#warning&#x27; build-*.log | grep -v &quot;warning:&quot; | sort -u
   13 | #warning &quot;Using production bootloader key&quot;
   16 | #warning Setting pages to 128
   22 | #warning &quot;Selecting prod bootloader key for pages==128&quot;
   48 |           #warning &quot;ROP==2 enabled&quot;

mkdir -p release/
rm release/*
rm: cannot remove &#x27;release/*&#x27;: No such file or directory
make: [Makefile:95: release-buildv] Error 1 (ignored)
nitropy fido2 util mergehex --attestation-key &quot;8611a1acd28d9dd41fbb5047c030818d5d4d7328baf87bf8141f70d396f2ae14&quot; --attestation-cert &quot;../../keys/attestation/device_cert.der&quot; --lock --pages 128 solo.hex bootloader.hex all.hex
Command line tool to interact with Nitrokey devices 0.11.2
Usage: nitropy fido2 util [OPTIONS] COMMAND [ARGS]...
Try &#x27;nitropy fido2 util -h&#x27; for help.

Error: No such command &#x27;mergehex&#x27;.
make: *** [Makefile:96: release-buildv] Error 2</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- pynitrokey (python313Packages.pynitrokey)
- pynitrokey.dist (python313Packages.pynitrokey.dist)
- python312Packages.nitrokey
- python312Packages.nitrokey.dist
- python312Packages.pynitrokey
- python312Packages.pynitrokey.dist
- python313Packages.nitrokey
- python313Packages.nitrokey.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nitrokey-fido2-firmware

  :white_check_mark: 8 packages built:

- pynitrokey (python313Packages.pynitrokey)
- pynitrokey.dist (python313Packages.pynitrokey.dist)
- python312Packages.nitrokey
- python312Packages.nitrokey.dist
- python312Packages.pynitrokey
- python312Packages.pynitrokey.dist
- python313Packages.nitrokey
- python313Packages.nitrokey.dist

---

Error logs: `aarch64-darwin`

nitrokey-fido2-firmware
<pre>src/memory_layout.h:16:2: warning: #warning Setting pages to 128 [-Wcpp]
writer.c:(.text._write_r+0x10): warning: _write is not implemented and will always fail

grep -F &#x27;#warning&#x27; build-*.log | grep -v &quot;warning:&quot; | sort -u
   13 | #warning &quot;Using production bootloader key&quot;
   16 | #warning Setting pages to 128
   22 | #warning &quot;Selecting prod bootloader key for pages==128&quot;
   48 |           #warning &quot;ROP==2 enabled&quot;

mkdir -p release/
rm release/*
rm: cannot remove &#x27;release/*&#x27;: No such file or directory
make: [Makefile:95: release-buildv] Error 1 (ignored)
nitropy fido2 util mergehex --attestation-key &quot;8611a1acd28d9dd41fbb5047c030818d5d4d7328baf87bf8141f70d396f2ae14&quot; --attestation-cert &quot;../../keys/attestation/device_cert.der&quot; --lock --pages 128 solo.hex bootloader.hex all.hex
Command line tool to interact with Nitrokey devices 0.11.2
Usage: nitropy fido2 util [OPTIONS] COMMAND [ARGS]...
Try &#x27;nitropy fido2 util -h&#x27; for help.

Error: No such command &#x27;mergehex&#x27;.
make: *** [Makefile:96: release-buildv] Error 2</pre>
