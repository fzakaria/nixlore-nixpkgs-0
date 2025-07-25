From: "jetjinser" <jetjinser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goldfish: init at 17.11.20
Date: Fri, 25 Jul 2025 11:49:00 +0000
Message-ID: <427863.c3117496118@nixpkgs.nixlore.dev>
In-Reply-To: <427863@nixpkgs.nixlore.dev>
References: <427863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427863#issuecomment-3117496118
X-GitHub-Login: jetjinser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a precaution (to avoid cases like #424485), please demonstrate that this package satisfies the criteria as listed in https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package.

Okay, I'll try to explain.

> Is the package ready for general use? We don't want to include projects that are too immature or are going to be abandoned immediately. In case of doubt, check with upstream.

Yes. Goldfish is based on the [s7 scheme](https://ccrma.stanford.edu/software/s7/), with additional SRFI libraries and a Scala-like DSL, and aims to be a implementation of R7RS-small. It also makes an effort to support cross-platform, and works well on darwin. (The s7 in nixpkgs doesn't, and I'd love to try to fix it, but I don't have darwin)

> Does the project have a clear license statement? Remember that software is unfree by default (all rights reserved), and merely providing access to the source code does not imply its redistribution. In case of doubt, ask upstream.

Yes. https://github.com/XmacsLabs/goldfish/blob/main/LICENSE

> How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories. Library packages should have at least one dependent.

Frankly, here are probably very few people who will use it (In this regard, it should be similar to s7 I guess), but it's an embedded scripting language for an editor [mogan](https://gitee.com/XmacsLabs/mogan) that is redeveloped based on GNU TeXmacs (which I plan to package later as well). It's an end-user application, and I'm optimistic that someone will use it.

> Is the software actively maintained upstream? Especially packages that are security-critical, rely on fast-moving dependencies, or affect data integrity should see regular maintenance.

Goldfish is currently under active development with regular releases, and the [XmacsLabs](https://github.com/XmacsLabs) community is maintaining it, so it won't be abandoned anytime soon.

> Are you willing to maintain the package? You should care enough about the package to be willing to keep it up and running for at least one complete Nixpkgs' release life-cycle. 

I'm one of the contributors to goldfish, so I'd like to maintain this package in nixpkgs so that people who are interested can use it.
