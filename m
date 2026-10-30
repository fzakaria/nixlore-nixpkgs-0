From: "avlnoir" <avlnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.gpu-unlock: init at 2.0.0-unstable-2026-10-28
Date: Fri, 30 Oct 2026 05:11:56 +0000
Message-ID: <580663.c6515519925@nixpkgs.nixlore.dev>
In-Reply-To: <580663@nixpkgs.nixlore.dev>
References: <580663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580663#issuecomment-6515519925
X-GitHub-Login: avlnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build-validated f7d955fd04637517dcedd0594f2b10d64a68960e on x86_64-linux.

The following all built successfully from this revision:

- `linuxPackages.gpu-unlock` with Linux 6.18.59.
- `linuxPackages_latest.gpu-unlock` with Linux 7.3.
- `linuxPackages.gpu-unlock.firmware` using the pinned NVIDIA 610.43.03 inputs.

Reproduction:

```sh
nix-build -A linuxPackages.gpu-unlock \
  -A linuxPackages_latest.gpu-unlock \
  -A linuxPackages.gpu-unlock.firmware \
  --arg config '{ allowUnfree = true; }' --no-out-link
```

Both installed modules have the expected vermagic, and all 16 firmware paths reported by `modinfo` match files in the firmware package. The two packaged GSP binaries and the NVIDIA license match their original installer members byte-for-byte.

I also built a test initrd using the documented example with early NVIDIA module loading enabled. It contains `gpu_unlock`, NVIDIA, `/bin/modprobe`, and all 16 required firmware files; decompressing the firmware reproduces the package contents. The generated service has the documented ordering and the `sysinit.target.wants` link, and `systemd-analyze verify` passes for `gpu-unlock.service`.

One fix is still needed: the new `cuda-gpu-unlock` identifier is missing from `doc/redirects.json`. `nix-build -A nixpkgs-manual --no-out-link` fails with:

```text
Identifiers present in the source must have a mapping in the redirects file.
    - cuda-gpu-unlock
```

Register it with:

```sh
nix-shell doc --run 'redirects add-content cuda-gpu-unlock index.html'
```

I confirmed that adding only this mapping in a temporary build override makes the manual build pass. No additional module or firmware packaging failures were found in these checks. Actual GPU unlocking and suspend/resume behavior have not been tested on hardware.

Build/artifact validation and this comment were prepared with OpenAI Codex, using `nix-build`, `modinfo`, Python byte comparisons, and `systemd-analyze verify`.
