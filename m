From: "ajbarryiii" <ajbarryiii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: fix node-pty C++ runtime lookup on Linux
Date: Tue, 06 Oct 2026 19:26:23 +0000
Message-ID: <569702.r5433571537@nixpkgs.nixlore.dev>
In-Reply-To: <569702@nixpkgs.nixlore.dev>
References: <569702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569702#pullrequestreview-5433571537
X-GitHub-Login: ajbarryiii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproduced on NixOS x86_64-linux (t3code 0.0.44, Electron 44.5.1): the desktop backend restart-loops with `NodePtyModuleLoadError`. Loading `prebuilds/linux-x64/pty.node` directly under Electron fails with `libstdc++.so.6: cannot open shared object file`, and `readelf -d` shows no RPATH/RUNPATH.

A local override prefixing `LD_LIBRARY_PATH` with `stdenv.cc.cc.lib` fixes it, so adding that path to the host `pty.node` RPATH matches what I found. I haven't built this PR myself.
