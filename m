From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/eval: allow local comparison with rebuilds
Date: Thu, 28 Aug 2025 15:13:32 +0000
Message-ID: <437934.c3233915843@nixpkgs.nixlore.dev>
In-Reply-To: <437934@nixpkgs.nixlore.dev>
References: <437934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437934#issuecomment-3233915843
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that, `./baseline` is a symlink. And when we pass that into eval, it will be transformed into a path via `builtins.path`, which *copies the symlink to the store*. But a symlink in the store will only help when the target of that symlink is also made available to the builder that tries to access it. But that's not the case, thus this will fail.

When using `readlink`, the link will be resolved before calling nix, nix will identify the store path passed and correctly make that store path available inside the builder.

I don't think we can properly solve this here :/

However, I changed the README slightly. It now has these two commands:

```
BASELINE=$(nix-build ci -A eval.all --no-out-link)

nix-build ci -A eval.full --arg baseline $BASELINE
```

This works because it doesn't use another symlink.
