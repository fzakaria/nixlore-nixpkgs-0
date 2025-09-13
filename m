From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_10: 10.15.1 -> 10.17.0
Date: Sat, 13 Sep 2025 12:10:54 +0000
Message-ID: <442505.c3288208806@nixpkgs.nixlore.dev>
In-Reply-To: <442505@nixpkgs.nixlore.dev>
References: <442505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442505#issuecomment-3288208806
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 👋 hey I added this error to pnpm. Do you have some logs where it was working before? I'm not convinced the prune would actually have been working

@tjenkinson Thanks for coming, one of the logs are available at https://cache.nixos.org/log/73xcb80m443dnwa07s92mirbizi0y1kg-vue-language-server-3.0.6.drv. It was built with pnpm 10.15.1, I think the output of `pnpm prune --prod` starts at "The modules directories will be removed and reinstalled from scratch", I'll check if it actually pruned it, because it showed a "Procceed (y/n)" prompt. However there's "true" printed right next to the prompt.

Edit: it was not pruned, running the build for `vue-language-server` with and without `pnpm prune --prod` results in a 258M big package. I think we should always set `CI=true` in that case. With `CI=true pnpm prune --prod` it's 39M :)
