From: "emberdart" <emberdart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] szurubooru: 2.5-unstable-2025-02-11 -> 2.5-unstable-2025-07-19, fix build for python3.13
Date: Sun, 24 Aug 2025 16:49:11 +0000
Message-ID: <427826.c3218232537@nixpkgs.nixlore.dev>
In-Reply-To: <427826@nixpkgs.nixlore.dev>
References: <427826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427826#issuecomment-3218232537
X-GitHub-Login: emberdart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up having to add some obvious packages like the following:
```
path = lib.mkForce (
        with pkgs;
          [
            coreutils-full
            envsubst
            ffmpeg_4-full
            gnused
          ]
        ++ (with python.pkgs; [
            alembic
            waitress
        ]));
```
but then it worked.
Thanks!
