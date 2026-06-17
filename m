From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_Anytype_0.54.11_=E2=86=92_0.55.4?=
Date: Wed, 17 Jun 2026 05:41:01 +0000
Message-ID: <518740.c4726434550@nixpkgs.nixlore.dev>
In-Reply-To: <518740@nixpkgs.nixlore.dev>
References: <518740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518740#issuecomment-4726434550
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same issue now appears for someone else: https://github.com/NixOS/nixpkgs/issues/532530. Both look like Node.js ran out of memory.
Could you try adding the following to the `anytype` derivation?
```nix
  env = {
    NODE_OPTIONS = "--max-old-space-size=8192";
  };
```

Or run the build from the PR below:
```sh
nix build github:nixos/nixpkgs/pull/532541/head#anytype --impure
```
