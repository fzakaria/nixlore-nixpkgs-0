From: "mortyccp" <mortyccp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs_24: fd tracking warnings ("opened in unmanaged mode twice") on aarch64-darwin due to libcxx 21 change
Date: Sun, 28 Jun 2026 11:39:51 +0000
Message-ID: <536039.c4825972511@nixpkgs.nixlore.dev>
In-Reply-To: <536039@nixpkgs.nixlore.dev>
References: <536039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536039#issuecomment-4825972511
X-GitHub-Login: mortyccp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixed by [#536043](https://github.com/NixOS/nixpkgs/pull/536043)

I noticed the OfBorg build logs for [#536043](https://logs.ofborg.org/?attempt_id=-ofborg-&key=nixos%2Fnixpkgs.536043) showed failures. After investigating, I suspect the failure was due to the `stdenv` override being applied unconditionally (including on Linux), which likely caused cross-compilation issues or cache busts.

I've pushed a fix to only apply the `libcxx` pin for Darwin in my fork: https://github.com/mortyccp/nixpkgs/commit/a69eacea0c06b69e6db2be37534c6918225f2786

I applied this on top of the `staging` branch and tested the build locally on `aarch64-darwin`. The build succeeds, and the fd tracking warnings are completely gone (0 warnings, down from ~1600). 

**Question about OfBorg logs:**
When looking at the logs in https://logs.ofborg.org/?attempt_id=-ofborg-&key=nixos%2Fnixpkgs.536043, I noticed the header says `system: aarch64-linux` but the log applies darwin-specific patches (e.g., `darwin-plistbuddy-workaround.patch`). Could you help me understand if OfBorg is cross-compiling to Darwin from a Linux builder? This is my first time interacting with OfBorg, and I want to ensure my Darwin-only override works correctly in CI.
