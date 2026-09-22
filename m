From: "jalaziz" <jalaziz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-mockery{,_2}: use buildGo127Module
Date: Tue, 22 Sep 2026 23:26:24 +0000
Message-ID: <565040.c5786031994@nixpkgs.nixlore.dev>
In-Reply-To: <565040@nixpkgs.nixlore.dev>
References: <565040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565040#issuecomment-5786031994
X-GitHub-Login: jalaziz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd assume that it is idiomatic for go mockery to build with nixpkgs default version of golang, and where consuming packages need a newer version they can bump the build like I have in sesh. I'm not confident of this, and would be eager to hear from someone on this.

This pattern already exists for `golangci-lint` which has a very similar constraint on needing the latest version of `golang.org/x/tools` to support the latest version of Go.

The issue is not so much a consuming package as it is that the binary itself (in a NixOS setting) is effectively broken for newer versions of Go which Nix already supports.

> I'd also be curious to know if packages still building with go 1.26 can consume mockery built with 1.27.

It should. `mockery` built against 1.27 just ensures that it can parse the latest language features. Go's compatibility guarantees handle the rest. `golang.org/x/tools` powers things like `gopls`, so it's designed to work across Go versions.
