From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildDotnetModule: disable IPv6 for darwin tests with local networking
Date: Mon, 30 Nov 2026 06:16:16 +0000
Message-ID: <592026.c7270475875@nixpkgs.nixlore.dev>
In-Reply-To: <592026@nixpkgs.nixlore.dev>
References: <592026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592026#issuecomment-7270475875
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless I'm mistaken, it would error out on earlier SDK versions. I think the last-value-wins logic landed in dotnet/sdk#45795, for 9.0.2xx.

If preventing errors like that is important, I could introduce a derivation attribute like
```nix
testDisableIPv6 ? stdenvNoCC.buildPlatform.isDarwin && finalAttrs.__darwinAllowLocalNetworking or false
```
and condition on that, so there's an override that we control without relying on upstream behavior.
