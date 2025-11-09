From: "zsliu98" <zsliu98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlsplitter: init at 0.2.0
Date: Sun, 09 Nov 2025 13:39:06 +0000
Message-ID: <459971.c3508328163@nixpkgs.nixlore.dev>
In-Reply-To: <459971@nixpkgs.nixlore.dev>
References: <459971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459971#issuecomment-3508328163
X-GitHub-Login: zsliu98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon I cannot make sure that building commands of all plugins will always be identical in the future, since several upstreams may make some changes. And sometimes I may change the plugin name if I want to make breaking changes to plugins, like from `ZL Equalizer` to `ZL Equalizer 2`.

Regarding the SIMD instructions, if NixOS can know the host CPU SIMD instruction set, the x86-64 plugin may have four version, which are built with `sse2`, `sse41`, `avx`, `avx2`. NixOS can install the one which matches the one with the largest register size on the host. However, the SIMD instruction set detected by NixOS **must agree with** the one detected by KFR.
Setting it to `sse2;avx;avx2` is the safest option as it covers `sse2` for older computers and uses `avx` or `avx2` for faster speed when supported.
