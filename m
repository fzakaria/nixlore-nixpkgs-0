From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: solvespace: frequent crashes
Date: Tue, 28 Oct 2025 09:24:59 +0000
Message-ID: <456311.c3455420643@nixpkgs.nixlore.dev>
In-Reply-To: <456311@nixpkgs.nixlore.dev>
References: <456311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456311#issuecomment-3455420643
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also confirm that removing the system mimalloc patch by clearing `patches` fixes the crashes:

```
solvespace = prev.solvespace.overrideAttrs (old: {
    patches = [];
});
```
