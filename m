From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfxstream: fix build with gcc15
Date: Tue, 02 Dec 2025 11:26:50 +0000
Message-ID: <467026.c3601557258@nixpkgs.nixlore.dev>
In-Reply-To: <467026@nixpkgs.nixlore.dev>
References: <467026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467026#issuecomment-3601557258
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New upstream repo (?) at https://github.com/google/gfxstream
seems to have extra 2 years worth of commits over what we (and other distros) build from:
https://android.googlesource.com/platform/hardware/google/gfxstream/+/refs/tags/v0.1.2-gfxstream-release
https://github.com/google/gfxstream/commit/23d05703b94035ac045df60823fb1fc4be0fdf1c
Not sure whether it is worth reporting as most files that error out on missing `cstdint` are not even there (or got renamed).
`AstcCpuDecompressor.h` had it added in:
https://github.com/google/gfxstream/commit/73a7048a600ccec3cf252969626e8bff071d4f8f
