From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.21
Date: Mon, 04 May 2026 00:18:43 +0000
Message-ID: <510466.c4367539513@nixpkgs.nixlore.dev>
In-Reply-To: <510466@nixpkgs.nixlore.dev>
References: <510466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510466#issuecomment-4367539513
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I've vendored this code in my own repository so I could have the nightly version as well, and I ran into an issue that you might face in the future as well.

When updating the packages, I noticed that it would sometimes provide two different hashes for the nodeModules derivation (https://github.com/limwa/nix-t3code/commit/56d37547e7267120c098b41f1d9b31f31d4c9798 and https://github.com/limwa/nix-t3code/commit/aa0d9651bd706b756468ab5b4292421c2614e908), which makes the derivation non-deterministic.

I downloaded the two `nodeModules` results and saw this:

```
❯ diff -r result-ojy result-ist
Only in result-ist/node_modules/.bun/update-browserslist-db@1.2.3+044c74c876d36fc3/node_modules/.bin: browserslist
```

If I were to guess, I would say that this is happening because `browserslist` depends on `update-browserslist-db`, and `update-browserslist-db` declares a peer dependency on `browserslist`. And so, when Bun is generating the package-local `.bin` directory for `update-browserslist-db`, sometimes it links the peer binary `browserslist -> ../browserslist/cli.js`, sometimes it skips it.

I still don't know of a possible workaround... 

EDIT: looks like there is a fix available upstream, still in a PR (https://github.com/oven-sh/bun/pull/29014). Using the `hoisted` linker appears to work though.
