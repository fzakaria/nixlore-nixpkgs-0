From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frigate: preset-vulkan requires ffmpeg-full
Date: Tue, 19 Aug 2025 18:19:28 +0000
Message-ID: <432298.c3201738786@nixpkgs.nixlore.dev>
In-Reply-To: <432298@nixpkgs.nixlore.dev>
References: <432298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432298#issuecomment-3201738786
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This increases the closure size of ffmpeg-headless by from 288.2 MiB to 300.82 MiB.

This might be even less because, in the real world, you have ffmpeg in a closure with a bunch of other stuff. Need to see what exactly those 12M are and perhaps compare closure size of ffmpeg with some packages you will most certainly have in a headless system, similar to what I did in https://github.com/NixOS/nixpkgs/pull/354952.

12M is quite a bit though.

We could consider enabling it in ffmpeg non-headless and using that for frigate but if this is required for proper Vulkan support, it should be in ffmpeg-headless IMHO.
