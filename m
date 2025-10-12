From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: Fix RiscV cross-compilation
Date: Sun, 12 Oct 2025 16:11:49 +0000
Message-ID: <450961.c3394787905@nixpkgs.nixlore.dev>
In-Reply-To: <450961@nixpkgs.nixlore.dev>
References: <450961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450961#issuecomment-3394787905
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, can we probably:

- Make the patch unconditional (it's usually me doing webkitgtk bumps, I will say conditional patch really will be forgotten) and remove the `stdenv,` in line 79 (by the way we use `clangStdenv` elsewhere this file...).
- Remove the unused `fix-ftbfs-riscv64.patch` file.

Since `pkgsCross.riscv64.webkitgtk_x_x` is an very expensive build for GHA (I will expect GHA to timeout) and you checked the `Tested basic functionality` box, do you mind sharing some screenshots of the build results?
