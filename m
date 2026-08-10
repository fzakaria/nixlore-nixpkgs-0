From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: fix eval on unsupported systems
Date: Mon, 10 Aug 2026 09:42:17 +0000
Message-ID: <542642.c5238508042@nixpkgs.nixlore.dev>
In-Reply-To: <542642@nixpkgs.nixlore.dev>
References: <542642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542642#issuecomment-5238508042
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Changes for `dbeaver-bin` which I maintain look good. I wanted to suggest dropping x86_64-darwin from the update script and sources, but it was already done in #541166 and #541145 (I just wasn't pinged because it was a treewide).
> 
> For other packages (e.g. `brave`) I'm not sure if it's good to default to x86_64-linux if the system is unsupported, why is it a problem if they fail to eval on a system they are not supported on?

Some packages are just throwing errors too early, even preventing `meta.platforms` to be evaluated on exotic platforms. So defaulting to x86_64-linux could be a temporary solution. It would be nice if we have such a CI check for riscv64-linux...
