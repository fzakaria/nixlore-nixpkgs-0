From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxPackages.nvidiaPackages: fetch open kernel module sources from NVIDIA, move nvidia-modprobe into nvidiaPackages
Date: Sat, 03 Oct 2026 12:42:28 +0000
Message-ID: <566223.c5969271471@nixpkgs.nixlore.dev>
In-Reply-To: <566223@nixpkgs.nixlore.dev>
References: <566223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566223#issuecomment-5969271471
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ferris-qq thanks for the rebuilds. All four points are addressed at 8e2b533d:

- `pkgs.nvidia-modprobe` now throws and points at `linuxPackages.nvidiaPackages.<driver>.modprobe`.
- The commit message lists the libXNVCtrl `checkPhase`.
- The README no longer says the helper script picks a URL, no longer reads as if `fabricmanagerSha256` alone enables fabricmanager, and no longer says an x86_64 build skips `sha256_32bit` for drivers older than 391.
- `verify.sh` counts only a 404 as not published, and a source whose URLs all return 404 fails the run.

The driver check stays, and the comment in `generic.nix` stays as it is, per your correction about a custom `url`.

AI disclosure: this comment was written with assistance from omp (DeepSeek V4.1 Flash).
