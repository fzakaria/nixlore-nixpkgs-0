From: "Popax21" <Popax21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSEnv: bind /etc/egl to fix EGL on NVIDIA systems
Date: Sat, 24 Oct 2026 15:46:08 +0000
Message-ID: <578041.c6386205466@nixpkgs.nixlore.dev>
In-Reply-To: <578041@nixpkgs.nixlore.dev>
References: <578041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578041#issuecomment-6386205466
X-GitHub-Login: Popax21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea; `libEGL_nvidia.so.0` (got the name wrong earlier, apologies) is sourced from the proprietary `nvidia-x11` blobs (regardless of whether the OSS or proprietary kernel modules are used), and I can't seem to find any indication that NVIDIA has open sourced this module yet.

So either NixOS needs to consistently plumb `/etc/egl` into everything that can use EGL, or set `__EGL_EXTERNAL_PLATFORM_CONFIG_DIRS` globally (incl. FHS envs) instead.
