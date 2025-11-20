From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui: build failures
Date: Thu, 20 Nov 2025 18:33:34 +0000
Message-ID: <461605.c3559483698@nixpkgs.nixlore.dev>
In-Reply-To: <461605@nixpkgs.nixlore.dev>
References: <461605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461605#issuecomment-3559483698
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can it be done by creating langchain4 and langchain-community4 to keep aging packages on life-support?

I thought about that, but it's not supported by nixpkgs -- you can only publish one version of a python package (even if you rename the other version).

You could build the required `langchain` versions in a `let` statement at the top of the derivation, but it's going to be tough to maintain.

Ideally, you could send PRs to make this work with langchain 1.x and/or langchain-classic and unpin the version.
