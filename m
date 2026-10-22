From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: bcachefs-tools
Date: Thu, 22 Oct 2026 15:52:09 +0000
Message-ID: <458071.c6345063471@nixpkgs.nixlore.dev>
In-Reply-To: <458071@nixpkgs.nixlore.dev>
References: <458071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458071#issuecomment-6345063471
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't been able to create a consistent reproduction for `bcachefs-tools`. 

I did check my local build logs and found the same `patchelf: open: Text file busy` occurring elsewhere.

`colmena` seems to hit it every time (well, 5 times out of 5 rebuilds) locally:

```
> nix build nixpkgs#colmena --rebuild --print-build-logs
...
colmena> Running phase: fixupPhase
colmena> shrinking RPATHs of ELF executables and libraries in /nix/store/6fwpgc8awhy23id884h9g79prig6z3yi-colmena-0.5.0
colmena> shrinking /nix/store/6fwpgc8awhy23id884h9g79prig6z3yi-colmena-0.5.0/bin/colmena
colmena> patchelf: open: Text file busy
```
