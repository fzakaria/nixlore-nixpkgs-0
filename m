From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frigate: preset-vulkan requires ffmpeg-full
Date: Sun, 10 Aug 2025 00:23:06 +0000
Message-ID: <432298.c3172257710@nixpkgs.nixlore.dev>
In-Reply-To: <432298@nixpkgs.nixlore.dev>
References: <432298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432298#issuecomment-3172257710
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like vulkan support is part of the minimal package, so the remaining question is what flag is required for the filters.

Per https://code.ffmpeg.org/FFmpeg/FFmpeg/src/commit/b08d7969c550a804a59511c7b83f2dd8cc0499b8/configure#L3978 I'd say we're looking for the spirv compiler or libglslang respectively, but there are no existing flags in our ffmpeg package, so I'm not sure why it would work with `ffmpeg-full`.
