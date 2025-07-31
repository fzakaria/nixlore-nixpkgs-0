From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Re-enable BPF support on powerpc64le
Date: Thu, 31 Jul 2025 11:27:55 +0000
Message-ID: <429053.c3139566574@nixpkgs.nixlore.dev>
In-Reply-To: <429053@nixpkgs.nixlore.dev>
References: <429053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429053#issuecomment-3139566574
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see a change in the derivation hash (`nix-instantiate -A systemd --argstr system powerpc64-unknown-linux-gnuabielfv1`, as well as `nix-instantiate -A pkgsCross.ppc64-elfv1.systemd --argstr system aarch64-linux` - that is, d5b6a55e1702a6d0be95b4e03e617d418ad48456 with the following cherry-picked on top:

 - cc-wrapper: Workaround gnuabielfv{1,2} support deficiency on Clang
 - ncurses: Add patch to recognise linux-gnuabielfv{1,2}
 - kexec-tools: Only force ELFv2 on ppc64 when the platform settings aggree
 - this PR (vs without this PR)

How am I holding this wrong?
