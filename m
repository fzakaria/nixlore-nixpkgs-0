From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: fix darwin build
Date: Sun, 22 Mar 2026 01:08:43 +0000
Message-ID: <501797.c4105059382@nixpkgs.nixlore.dev>
In-Reply-To: <501797@nixpkgs.nixlore.dev>
References: <501797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501797#issuecomment-4105059382
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Small question, I fixed the building of the package myself by adding actool as a native dependency if Darwin. Why didn’t you do that?

That results in an impure build which gets elements from the host system. I'm trying to remove that issue by providing our own implementation of `actool` which does the same thing, but actually gets built in nixpkgs. This means you don't have to have the whole `xcode` installed and the build can pass on hydra. (also the bonus of actually knowing how it works and having some control over the version behaviour - otherwise we'd have different things built on different systems - xcode changes behaviours and formats... randomly)
