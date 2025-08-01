From: "49016" <49016@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.modules: Add hint when using `config` in `imports`
Date: Fri, 01 Aug 2025 20:12:16 +0000
Message-ID: <430204.c3145661749@nixpkgs.nixlore.dev>
In-Reply-To: <430204@nixpkgs.nixlore.dev>
References: <430204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430204#issuecomment-3145661749
X-GitHub-Login: 49016
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it with a couple of other cases, for example when recursing on `config.x = config.x` and [it does not show up there](https://gist.github.com/49016/1d8c8be8ee32b6d48caa91343e8901cb) as at that point `applyModuleArgs` is done running already; this only happens when the error is in evaluating the arguments themselves, so it seems to be fine here.

(Also sorry for the 2nd force push now, somehow the `~/git/nixpkgs]$ nix-shell --run treefmt` disagrees with the GH Action, I just manually applied the patch now lol)
