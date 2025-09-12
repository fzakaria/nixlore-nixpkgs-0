From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lixPackageSets.lix_2_9{1,2}: drop
Date: Fri, 12 Sep 2025 03:41:11 +0000
Message-ID: <426260.c3283537225@nixpkgs.nixlore.dev>
In-Reply-To: <426260@nixpkgs.nixlore.dev>
References: <426260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426260#issuecomment-3283537225
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius I think the patch from https://github.com/NixOS/nixpkgs/pull/413730 / https://gerrit.lix.systems/c/lix/+/3731 got inadvertently dropped with your [last force-push](https://github.com/NixOS/nixpkgs/compare/984ba8b0ec23c93ba25c6654d604fcbfe2d9eebb..db848140ebc769990ed8b86d610d511bc5c45b92), causing the build to fail for `lix_2_93`:
```
./lix/libcmd/markdown.cc:18:10: error: field designator 'cols' does not refer to any field in type 'struct lowdown_opts'
   18 |         .cols = (size_t) std::max(windowWidth - 5, 60),
      |         ~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../lix/libcmd/markdown.cc:19:10: error: field designator 'hmargin' does not refer to any field in type 'struct lowdown_opts'
   19 |         .hmargin = 0,
      |         ~^~~~~~~~~~~
../lix/libcmd/markdown.cc:20:10: error: field designator 'vmargin' does not refer to any field in type 'struct lowdown_opts'
   20 |         .vmargin = 0,
      |         ~^~~~~~~~~~~
```
That patch should probably stay in place unless there's an imminent release of Lix 2.93.4 (the release branch _does_ have the patch backported).

As a quick workaround, `lixPackageSets.git.lix` still builds fine!
