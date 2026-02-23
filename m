From: "mfsch" <mfsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: 0.27.1 -> 0.28.0
Date: Mon, 23 Feb 2026 14:48:46 +0000
Message-ID: <492298.c3945202828@nixpkgs.nixlore.dev>
In-Reply-To: <492298@nixpkgs.nixlore.dev>
References: <492298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492298#issuecomment-3945202828
X-GitHub-Login: mfsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve pushed a new version that fetches the patch from the Firefox repo, and with that both SpiderMonkey and 0 A.D. appear to build and run fine. Three questions remain:
- Should we directly patch `spidermonkey_128` instead of overriding it just for `zeroad`? From what I can tell, `cjs` is the only other package which depends on `spidermonkey_128` currently.
- Should we also apply other patches from the 0ad repo? From what I can tell reading the [patch script](https://gitea.wildfiregames.com/0ad/0ad/src/branch/main/libraries/source/spidermonkey/patches/patch.sh), the other patches are all related to the build so as long as the Nix builds complete we probably don’t need them. The 32-bit fix is already applied in nixpkgs, but I’m not sure if the macOS patch is needed.
- It looks like `zeroad` was the only user of `spidermonkey_115` in nixpkgs. Should this be removed now?
