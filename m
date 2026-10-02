From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxPackages.nvidiaPackages: fetch open kernel module sources from NVIDIA, move nvidia-modprobe into nvidiaPackages
Date: Fri, 02 Oct 2026 16:11:47 +0000
Message-ID: <566223.c5956397236@nixpkgs.nixlore.dev>
In-Reply-To: <566223@nixpkgs.nixlore.dev>
References: <566223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566223#issuecomment-5956397236
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ferris-qq both points are addressed at ba1087cd.

1. A URL that does not exist no longer fails the run. It is reported separately and the exit status stays 0 (`1/2 URL(s) matched their declared hash, 1 URL(s) not published: dc_570-passthru-modprobe-x86_64-u0`); `--strict` fails on it again, and `--prefetch` no longer fails because one of the URLs is not published yet.

2. No versioned `name`. Instead the packages that own a hash now check what they built: `versionCheckHook` for nvidia-modprobe, nvidia-settings and nvidia-persistenced, `modinfo -F version` for the open and the non-open kernel modules, and for the driver the `NV_VERSION_STRING` declaration in its sources with a library-name fallback for libs-only builds, because none of its executables reports the driver version without a loaded driver. A stale source fails the build, for example `the driver sources do not declare version 999.0.0: ccflags-y += -DNV_VERSION_STRING=\"595.104.02\"`.

libnvidia-container's copy of nvidia-modprobe stays out of scope, it is not under `linuxPackages.nvidiaPackages`.

AI disclosure: this comment was written with assistance from omp (DeepSeek V4.1 Flash).
