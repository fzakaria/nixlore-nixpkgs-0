From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdrhistogram_c: 0.11.9 -> 0.11.10
Date: Thu, 09 Jul 2026 19:23:15 +0000
Message-ID: <538019.c4928744686@nixpkgs.nixlore.dev>
In-Reply-To: <538019@nixpkgs.nixlore.dev>
References: <538019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538019#issuecomment-4928744686
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this PR appears to have caused a nodejs rebuild. on commit aaa19ec5d983f1c69cf7ed135b0c589553faaf40 (the previous commit to master) on x86_64-linux, `nix eval -f . nodejs-slim.drvPath` is `/nix/store/9xxr73lbib4w3skj77ls74v14zcw16mq-nodejs-slim-24.18.0.drv`. on 59c9303339666f8f38fd20b78b4a6a51c69d4759 (this merge commit), `nix eval -f . nodejs-slim.drvPath` is `/nix/store/lknj8q28wdmvs2mnwxjx9gkgbhbfc7a4-nodejs-slim-24.18.0.drv`. this seems to be because #517830 just made it to master via staging-next yesterday, so CI didn't pick it up when this PR was made. sending a revert, this will need to go again via staging.
