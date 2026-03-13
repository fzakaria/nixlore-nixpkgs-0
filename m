From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Fri, 13 Mar 2026 19:15:31 +0000
Message-ID: <498612.c4057414713@nixpkgs.nixlore.dev>
In-Reply-To: <498612@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#issuecomment-4057414713
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure how exactly we can make this work but is there some way to avoid needing to set `__EGL_EXTERNAL_PLATFORM_CONFIG_DIRS` manually to `/run/opengl-driver/share/egl/egl_external_platform.d/`?

Currently, attempting to run a program like `losslesscut` won't use the GPU and complain with some EGL error (`libEGL warning: egl: failed to create dri2 screen`). Setting that env var works around it but really shouldn't be required by the user.
