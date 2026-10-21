From: "MaxWipfli" <MaxWipfli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: insync
Date: Wed, 21 Oct 2026 11:47:44 +0000
Message-ID: <576779.c6315144792@nixpkgs.nixlore.dev>
In-Reply-To: <576779@nixpkgs.nixlore.dev>
References: <576779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576779#issuecomment-6315144792
X-GitHub-Login: MaxWipfli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to fix the issue by removing the `QtWebEngineProcess.debug` file. This leads to a successful build, but `insync --help` then segfaults. Some AI-assisted debugging with Codex and `strace` suggests that this could be related to [this `patchelf` issue](https://github.com/NixOS/patchelf/issues/674).

So there seem to be two layered issues which need to be resolved.
