From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rancher: make preloaded images detect derivation changes
Date: Thu, 10 Sep 2026 06:31:35 +0000
Message-ID: <552640.c5614207560@nixpkgs.nixlore.dev>
In-Reply-To: <552640@nixpkgs.nixlore.dev>
References: <552640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552640#issuecomment-5614207560
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Users probably have to remove stale/dangling image symlinks after this lands, but IMO that is ok (links currently need to be cleaned up when images are removed as well).

I added that to the changelog.



> most other nixos modules also don't test whether resources are actually replaced during a rebuild

Well, that's the feature I'm adding here, and that's what I wanted to test. I think an E2E test is the appropriate because we need to make sure that i.e. k3s and rke support subfolders and symlinks, things that happen to be supported but aren't actually documented.

And since I want this to be declarative, IMHO the specialization switch is the cleanest way to do that in the test.

IMHO it's better with it than without it.
