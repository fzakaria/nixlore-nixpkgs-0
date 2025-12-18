From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkrun-efi: 1.15.1 -> 1.16.0
Date: Thu, 18 Dec 2025 04:19:28 +0000
Message-ID: <470866.c3668292168@nixpkgs.nixlore.dev>
In-Reply-To: <470866@nixpkgs.nixlore.dev>
References: <470866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470866#issuecomment-3668292168
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should not use a pre-built binary unless we really have to. The debian sysroot environment upstream uses is also not a good fit for nixpkgs. (We may have to patch it out for the next version after `1.16.0`.)

I believe we have `pkgsCross` infractructure in place to build (some) Linux binaries on Darwin, and it should be relatively easy to build something as simple as a dumb `init`. [Dependencies](https://github.com/containers/libkrun/blob/6432eb8ba55cc2338e92d9f075b6b4e7c6900a2d/Makefile#L142) are very limited.
