From: "Vo1dSh4d0w" <Vo1dSh4d0w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cloudfoundry-cli: added cli plugin support
Date: Mon, 30 Nov 2026 08:06:27 +0000
Message-ID: <573214.c7272489421@nixpkgs.nixlore.dev>
In-Reply-To: <573214@nixpkgs.nixlore.dev>
References: <573214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573214#issuecomment-7272489421
X-GitHub-Login: Vo1dSh4d0w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @JohnRTitor . Thanks for your review! I have fixed all issues you mentioned. The issue for the test failure was the fact that the PR was originally tested with Go 1.26.8. With Go 1.27.4, a dependency panicked. I updated the multiapps plugin to 3.12.0 which does no longer depend on that package.

I also set `__darwinAllowLocalNetworking = true` , because some of the unit tests start local HTTP servers. I hadn't noticed that because I built unsandboxed on Darwin.
