From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] level-zero: Fix NixOS GPU driver lookup
Date: Mon, 29 Sep 2025 09:31:46 +0000
Message-ID: <432446.r3278797691@nixpkgs.nixlore.dev>
In-Reply-To: <432446@nixpkgs.nixlore.dev>
References: <432446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432446#pullrequestreview-3278797691
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would allow you to achieve the same effect, while making it easier for downstream users to override should they need to.

It also avoids the footgun that the current implementation runs into with the here-doc:

```
$ cat result/nix-support/setup-hook
# Setup-hook to add Intel OpenGL driver libs to LD_LIBRARY_PATH if available
if [ -d /run/opengl-driver/lib ]; then
  export LD_LIBRARY_PATH="/run/opengl-driver/lib:"
fi
if [ -d /run/opengl-driver-32/lib ]; then
  export LD_LIBRARY_PATH="/run/opengl-driver-32/lib:"
fi
```

Note how the previous `$LD_LIBRARY_PATH` is shadowed, because the `EOF` was not wrapped with quotes. Because of this error i'm marking this as "changes needed"
