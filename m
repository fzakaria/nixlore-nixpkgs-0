From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 2025.1.5526-1 -> 2026.0.5677-1
Date: Tue, 01 Sep 2026 12:21:47 +0000
Message-ID: <558407.c5493862962@nixpkgs.nixlore.dev>
In-Reply-To: <558407@nixpkgs.nixlore.dev>
References: <558407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558407#issuecomment-5493862962
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Filtering a trace, with:
```
strace \
        -f \
        -tt \
        -T \
        -yy \
        -s 512 \
        -o workspaces.strace \
        ./result/bin/workspacesclient
```
I found this:
```
410255 14:18:08.732145 writev(2<pipe:[1228261]>, [{iov_base="/usr/lib/x86_64-linux-gnu/workspacesclient/workspacesclientdcv", iov_len=62}, {iov_base=": ", iov_len=2}, {iov_base="error while loading shared libraries", iov_len=36}, {iov_base=": ", iov_len=2}, {iov_base="libavcodec.so.62", iov_len=16}, {iov_base=": ", iov_len=2}, {iov_base="cannot open shared object file", iov_len=30}, {iov_base=": ", iov_len=2}, {iov_base="No such file or directory", iov_len=25}, {iov_base="\n", iov_len=1}], 10) = 178 <0.000011>
409910 14:18:08.732214 <... read resumed>, "/usr/lib/x86_64-linux-gnu/workspacesclient/workspacesclientdcv: error while loading shared libraries: libavcodec.so.62: cannot open shared object file: No such file or directory\n", 1024) = 178 <0.000010>
```
Now going to check where this library is from...
