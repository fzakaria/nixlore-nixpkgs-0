From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.difftastic
Date: Tue, 15 Jul 2025 10:04:25 +0000
Message-ID: <425367.c3072995486@nixpkgs.nixlore.dev>
In-Reply-To: <425367@nixpkgs.nixlore.dev>
References: <425367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425367#issuecomment-3072995486
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible workaround(?)
```nix
pkgsStatic.difftastic.overrideAttrs (oa: {
  env.RUSTFLAGS = (oa.env.RUSTFLAGS or "") + " -C relocation-model=static";
});
```
