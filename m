From: "rosscarter154" <rosscarter154@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: fix static builds
Date: Tue, 20 Oct 2026 16:14:48 +0000
Message-ID: <576043.c6295531263@nixpkgs.nixlore.dev>
In-Reply-To: <576043@nixpkgs.nixlore.dev>
References: <576043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576043#issuecomment-6295531263
X-GitHub-Login: rosscarter154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you provide a little more context about the end goal here? Like beyond making a static build not fail, why do you want a static build in the first place, what kind of function will the resulting machine perform, do you actually need TPM stuff to work, or are you just trying to get a dependent library/app to build?
> 
> I don't think this will break dynamically linked builds, but it might also really balloon binary sizes if there's a narrow application in mind.

Yeah we have an application that needs to run in nixos stage 1 that needs these libraries as dependencies. We also depend on some other, slightly heavier libraries for it as well. For us, the tradeoff in the initrd overall size was better for using this application statically linked rather than copying in all those runtime dynamically linked dependencies. We do need TPM stuff to work for this. The nice part is that this is opt in and only affects people who intentionally choose to use the static package set.
