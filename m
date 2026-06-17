From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: anytype
Date: Wed, 17 Jun 2026 05:47:44 +0000
Message-ID: <532530.c4726471320@nixpkgs.nixlore.dev>
In-Reply-To: <532530@nixpkgs.nixlore.dev>
References: <532530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532530#issuecomment-4726471320
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an out-of-memory error of the Node.js ecosystem. Could you try adding the following to the `anytype` derivation?
```nix
  env = {
    NODE_OPTIONS = "--max-old-space-size=8192";
  };
```

Or run the build from the PR below:
```sh
nix build github:nixos/nixpkgs/pull/532541/head#anytype --impure
```
