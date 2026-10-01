From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazarus: fix build
Date: Thu, 01 Oct 2026 13:50:46 +0000
Message-ID: <568901.rc4156118846@nixpkgs.nixlore.dev>
In-Reply-To: <568901.patch.d02c4b3f3dbc@nixpkgs.nixlore.dev>
References: <568901@nixpkgs.nixlore.dev> <568901.patch.d02c4b3f3dbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568901#discussion_r4156118846
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fpc/lazarus.nix b/pkgs/development/compilers/fpc/lazarus.nix

```suggestion
        ldFlags = ''$(echo "$NIX_LDFLAGS" | sed -re 's/-rpath [^ ]+//g' | 
                                         sed -re 's/(^ *| *$)//g;')'';
```

And then the later change is no longer needed.

Thanks for figuring out the issue with the spaces in the wrong places! (There are many ways to write the trimming, of course — no opinion between them)

I think this is better as it still allows other `NIX_LDFLAGS` from the surrounding environment (the wrapper's complaint is not very relevant to this case, but this way it is also properly fixed not masked)
