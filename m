From: "Videl" <Videl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beads: 0.42.0 -> 1.0.0
Date: Sat, 21 Mar 2026 11:34:41 +0000
Message-ID: <498876.c4103149433@nixpkgs.nixlore.dev>
In-Reply-To: <498876@nixpkgs.nixlore.dev>
References: <498876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498876#issuecomment-4103149433
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried using the package but it says I am missing `dolt`. Do you have it installed on your system maybe?

```
❯ /nix/store/774sgcphm7r35rczmy1spgkjwmq7pc5i-beads-0.61.0/bin/bd init
Error: failed to open Dolt store: Dolt server unreachable at 127.0.0.1:0 and auto-start failed: dolt is not installed (not found in PATH)
```

You could add a wrapper like this to have dolt in the path:

```nix
  makeBinaryWrapper,
  dolt,
```
and:
```nix
    wrapProgram $out/bin/bd \
      --prefix PATH : ${
      lib.makeBinPath [
        dolt
      ]
    }
```

also don't forget to squash all the changes for the package update in the relevant commit (keep the maintainer commit separate).

Edit: dolt was introduced in v0.47.2.
