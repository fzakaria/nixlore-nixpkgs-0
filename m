From: "KaiStarkk" <KaiStarkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `mkLibretroCore`: split output
Date: Thu, 10 Sep 2026 01:14:27 +0000
Message-ID: <561765.r5161652906@nixpkgs.nixlore.dev>
In-Reply-To: <561765@nixpkgs.nixlore.dev>
References: <561765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561765#pullrequestreview-5161652906
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the shared RetroArch wrapper also needs paths = [ retroarch-bare ] ++ map lib.getLib cores;. Otherwise the split leaves core libraries out of retroarch.withCores, retroarch-free, retroarch-full. I did a quick search for consumers of the libretro cores outside retroarch, it seems like one other (Parallel Launcher) would also be affected since it uses wrapRetroArch.
I'm a new maintainer though so maybe wait for review from a more experience reviewer too.
