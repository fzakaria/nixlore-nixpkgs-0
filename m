From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPnpmDeps: fetcherVersion 3 hash is not consistent on github actions runners
Date: Sat, 31 Jan 2026 12:21:37 +0000
Message-ID: <484013.c3828347233@nixpkgs.nixlore.dev>
In-Reply-To: <484013@nixpkgs.nixlore.dev>
References: <484013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484013#issuecomment-3828347233
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huge thanks for reaching out to them and fixing it! Yea, let's hope it will be in the next v10 release :)

I don't want to force extra work on you, only if you are interested in improving pnpm inside nixpkgs and have the time.
https://github.com/pnpm/pnpm/issues/5315 is blocking us from using `pnpm deploy`. I admit I haven't done a lot of research on it, but if my understanding is correct it should improve packaging by a lot.
Currently some Nix packages built with pnpm ship many megabytes or even gigabytes of `node_modules` which are mostly unnecessary. Not shipping `node_modules` will make some/most packages not work at all, because there are references to that in the built e.g. `dist` folder.
`pnpm deploy` should reduce this and we could get rid of `pnpm prune` and hacky manual cleanups that try to remove some of the unnecessary files.
https://github.com/NixOS/nixpkgs/blob/dc98539d97f206d29ce148c5b013f71412bd7678/pkgs/by-name/n8/n8n/package.nix#L63-L84
