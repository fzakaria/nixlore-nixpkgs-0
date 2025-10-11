From: "Daviey" <Daviey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conduit: fix reproducibility by not leaking kernel version
Date: Sat, 11 Oct 2025 14:52:32 +0000
Message-ID: <450843.c3393397803@nixpkgs.nixlore.dev>
In-Reply-To: <450843@nixpkgs.nixlore.dev>
References: <450843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450843#issuecomment-3393397803
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Agree, I get the same path here: `/nix/store/9s33db4a83wkiczjdwpjcyb4b7c0m8c0-conduit-0.9.5`

  Tested with nixpkgs-review on kernel 6.12.51:

```
  $ nix-store -q --outputs /nix/store/qib78c5rhm58lmn75kicgbcv6ywxj3am-conduit-0.9.5.drv
  /nix/store/9s33db4a83wkiczjdwpjcyb4b7c0m8c0-conduit-0.9.5
```

and

```
  $ strings /nix/store/9s33db4a83wkiczjdwpjcyb4b7c0m8c0-conduit-0.9.5/lib/libconduit.so | grep -E "6[0-9]+[0-9]+"
  (no output - kernel version not leaked)
```
