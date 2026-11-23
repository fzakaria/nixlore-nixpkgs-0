From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildDotnetModule: disable IPv6 for darwin tests with local networking
Date: Mon, 23 Nov 2026 14:45:41 +0000
Message-ID: <592026.c7104493678@nixpkgs.nixlore.dev>
In-Reply-To: <592026@nixpkgs.nixlore.dev>
References: <592026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592026#issuecomment-7104493678
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure we should make this default behaviour.  I believe the vstest/sandbox problem is what I described in:

https://github.com/NixOS/nixpkgs/pull/491217#issuecomment-3936680891

But that doesn't mean that there's a problem with ipv6 in general.  It's just the way vstest uses dual mode sockets.

I wonder if we could apply this fix in fetch-nupkg/overrides.nix for the vstest package.
