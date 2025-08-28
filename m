From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/eval: allow local comparison with rebuilds
Date: Thu, 28 Aug 2025 14:55:13 +0000
Message-ID: <437934.c3233835777@nixpkgs.nixlore.dev>
In-Reply-To: <437934@nixpkgs.nixlore.dev>
References: <437934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437934#issuecomment-3233835777
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it's that readlink stuff again. So currently, you'd need to do this:

```
nix-build ci -A eval.full --arg baseline $(readlink ./baseline)
```

on the second step. Maybe we should fix this once and for all - but I have no idea where the `./baseline` symlink is not followed properly...
