From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: certificate-ripper
Date: Tue, 30 Dec 2025 15:50:56 +0000
Message-ID: <475225.c3699769043@nixpkgs.nixlore.dev>
In-Reply-To: <475225@nixpkgs.nixlore.dev>
References: <475225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475225#issuecomment-3699769043
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nix-build -A certificate-ripper.src --check` works for me. I'm thinking this is doing something slightly different.

I had thought  `--check` (please correct me if I'm wrong!) rebuilds the top level derivation (which is the `.src` attribute). But, the intermediate deps are pulled from the cache still. And, it's an intermediate attribute that `certificate-ripper.src` fails on which I imagine comes from nixos.cache.org that is failing for me:

`error: Cannot build '/nix/store/3q34cv7bpapwn2ncc3l1hi5yjbymjh1a-maven-deps-certificate-ripper-jar-2.4.1.drv'.`

I think it's necessary to say `--substituters ""` after GCing all paths involved to see the failure. Any chance you could try pruning and building with --substituters ""?

> ripper.src.src

Youch, that is confusing. Is this a common paradigm for java packages in nixpkgs?
