From: "RohanHart" <RohanHart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 2025.1.5526-1 -> 2026.0.5677-1
Date: Tue, 01 Sep 2026 09:28:48 +0000
Message-ID: <558407.c5491880554@nixpkgs.nixlore.dev>
In-Reply-To: <558407@nixpkgs.nixlore.dev>
References: <558407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558407#issuecomment-5491880554
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should fix it: https://github.com/NixOS/nixpkgs/pull/558733

The errors to look for in the strace logs are of the form
```
[pid 1897539] writev(2, [{iov_base="/usr/lib/x86_64-linux-gnu/worksp"..., iov_len=62}, {iov_base=": ", iov_len=2}, {iov_base="error while loading shared libra"..., iov_len=36}, {iov_base=": ", iov_len=2}, {iov_base="libfido2.so.1", iov_len=13}, {iov_base=": ", iov_len=2}, {iov_base="cannot open shared object file", iov_len=30}, {iov_base=": ", iov_len=2}, {iov_base="No such file or directory", iov_len=25}, {iov_base="\n", iov_len=1}], 10 <unfinished ...>
```
