From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] judy: add dev & man outputs
Date: Mon, 26 Jan 2026 11:44:13 +0000
Message-ID: <482252.c3799156174@nixpkgs.nixlore.dev>
In-Reply-To: <482252@nixpkgs.nixlore.dev>
References: <482252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482252#issuecomment-3799156174
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build all direct dependencies of `judy` with:

```
nix build --cores 4 --max-jobs 1 -Lf. --keep-going gtkwave miredo saunafs stress-ng zmap mariadb_{106,1011,114,118} php8{2,3,4}Extensions.memprof
```

And only `memprof` had to be adjusted. Hence I'm merging.
