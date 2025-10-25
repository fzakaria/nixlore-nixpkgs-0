From: "ndonfris" <ndonfris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish-lsp: 1.0.10 -> 1.1.0
Date: Sat, 25 Oct 2025 02:38:02 +0000
Message-ID: <446470.c3445516730@nixpkgs.nixlore.dev>
In-Reply-To: <446470@nixpkgs.nixlore.dev>
References: <446470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446470#issuecomment-3445516730
X-GitHub-Login: ndonfris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sidenote @ndonfris: is there a way to stop the build time from being injected into the package for the info subcommand? As it stands, the package is currently non-reproducible because of this

I don't think so currently but I'm not sure that I follow the request entirely. Could you expand on how you expect the build-time to be reproducible, or how it is not currently?

The build-time feature was designed to make it clearer what server installation/build is being used by running after the [`postinstall`](https://github.com/ndonfris/fish-lsp/blob/cc77cf3f0cf7946486ae26b64e5a176de5642098/package.json#L67)/`build:*` script. It intentionally wasn't designed to be reproducible (in the sense of showing commit/publish date) -- the goal is showing when the local build finished on that machine. During active development, especially with file watchers re-triggering builds, it can be useful to use this for confirming that an open language client is synced to the correct build.

Assuming that this is not working for nix builds, a few fixes come to mind:
- Entirely skip `out/build-time.json` creation, which package.json script [`postinstall`](https://github.com/ndonfris/fish-lsp/blob/cc77cf3f0cf7946486ae26b64e5a176de5642098/package.json#L67)/[`sh:build-time`](https://github.com/ndonfris/fish-lsp/blob/cc77cf3f0cf7946486ae26b64e5a176de5642098/package.json#L77) run. This could be supported by checking for an env var (like `REPRODUCIBLE_BUILD=1`, or another nix specific variable if one exists) in the server's [`scripts/build-time` script](https://github.com/ndonfris/fish-lsp/blob/master/scripts/build-time).

- Instead of embedding build-time in a virtual JSON file that gets read at runtime of the `fish-lsp`, we could check the binary's `fs.stat()` modification time directly. It still won't be reproducible in the sense that identical package sources would have the same timestamp across different builds, but is worth considering 

- Avoid `yarn install` scripts for `postinstall` and/or change when `yarn sh:build-time` is used in this nixpkg

@llakala 
What's your preferred approach? Do you have other recommendations for handling this?
