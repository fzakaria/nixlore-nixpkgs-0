From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: lvm2.man (run path)
Date: Tue, 26 Aug 2025 18:49:35 +0000
Message-ID: <434933.c3225336295@nixpkgs.nixlore.dev>
In-Reply-To: <434933@nixpkgs.nixlore.dev>
References: <434933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434933#issuecomment-3225336295
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-build --option extra-sandbox-paths '/run/dev-null=/dev/null' -E '
with import <nixpkgs> {}; 
    runCommand "test" {} 
        "ls -laR /run"
'
```
That doesn't look that bad, actually…
