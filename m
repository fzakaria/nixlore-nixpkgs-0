From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shaderc: move to by-name, unvendor glslang, 2025.3 -> 2025.5
Date: Thu, 15 Jan 2026 19:06:25 +0000
Message-ID: <477464.c3756420230@nixpkgs.nixlore.dev>
In-Reply-To: <477464@nixpkgs.nixlore.dev>
References: <477464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477464#issuecomment-3756420230
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke ffmpeg_full builds, specifically tests fail to link with

```
┃        > /nix/store/nki6kv8c7ljlcgvihm7xnwrqi8i49cvn-binutils-2.44/bin/ld: libavfilter/libavfilter.a(vulkan_shaderc.o): undefined reference to symbol 'shaderc_compile_options_initialize'
┃        > /nix/store/nki6kv8c7ljlcgvihm7xnwrqi8i49cvn-binutils-2.44/bin/ld: /nix/store/bf5s4smqcx5vhb6jvwdcd3502lfq2dql-shaderc-2025.5-lib/lib/libshaderc_shared.so.1: error adding symbols: DSO missing from command line
```

Or similar. I'm going to skip the tests for ffmpeg builds with shaderc for now, but we'll want a better solution.
