From: "ndonfris" <ndonfris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish-lsp: 1.0.10 -> 1.1.0
Date: Thu, 09 Oct 2025 23:53:28 +0000
Message-ID: <446470.c3387811620@nixpkgs.nixlore.dev>
In-Reply-To: <446470@nixpkgs.nixlore.dev>
References: <446470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446470#issuecomment-3387811620
X-GitHub-Login: ndonfris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd love to see a build script that combined the first few, but exclude building completions, so we don't have to rely on running every script individually.

I think you should be able to use `yarn build:npm` for building `dist/` before the patchShebangs happens  

```diff
- yarn --offline run-s -sn sh:build-time build:all sh:relink
+ yarn --offline build:npm 
  patchShebangs dist/fish-lsp  
```

Of course, if that isn't successful, I can add a simple `build:nix` script to [`package.json`](https://github.com/ndonfris/fish-lsp/blob/master/package.json).
