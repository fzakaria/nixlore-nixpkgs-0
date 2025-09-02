From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] azure-cli: 2.75.0 -> 2.76.0
Date: Tue, 02 Sep 2025 14:20:34 +0000
Message-ID: <432016.c3245569381@nixpkgs.nixlore.dev>
In-Reply-To: <432016@nixpkgs.nixlore.dev>
References: <432016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432016#issuecomment-3245569381
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Been looking a bit at this today. I still can't really figure out why it can't find the modules. Even if we remove the `az self-test` call and add the modules to `pythonImportsCheck` it fails at that step. I can see that they are included in the wrapper and they seems to be found in the packages themselves. I wonder if there's some shadowing going on in the `azure.mgmt.resources` module maybe?
> 
> v2.77 was released, we could check if it works with that release. Not sure when I'll find the time.

I think I solved it in this PR: https://github.com/NixOS/nixpkgs/pull/439522

I did a pretty hacky join of the packages but it seems to work
