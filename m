From: "swsammy" <swsammy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncnn: 20250503 -> 20261020
Date: Fri, 02 Oct 2026 05:42:12 +0000
Message-ID: <443347.c5946268749@nixpkgs.nixlore.dev>
In-Reply-To: <443347@nixpkgs.nixlore.dev>
References: <443347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443347#issuecomment-5946268749
X-GitHub-Login: swsammy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only failing dependent, video2x, breaks because ncnn 20250916 removed
`Option::use_shader_pack8`, which video2x's bundled RIFE library still uses.
#569305 applies the upstream fix; it builds against both the current
ncnn and this bump.

Built locally on x86_64-linux with this PR plus that fix: ncnn, video2x,
realesrgan-ncnn-vulkan, realcugan-ncnn-vulkan, upscayl-ncnn and upscaler all
build.

@TilCreator, could you take a look? If the maintainer isn't available, could a
committer merge this once #569305 is in?
