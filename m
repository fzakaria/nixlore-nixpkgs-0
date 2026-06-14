From: "jalseth" <jalseth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gimp: Crashes after splash screen
Date: Sun, 14 Jun 2026 05:43:18 +0000
Message-ID: <531558.c4700833589@nixpkgs.nixlore.dev>
In-Reply-To: <531558@nixpkgs.nixlore.dev>
References: <531558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531558#issuecomment-4700833589
X-GitHub-Login: jalseth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed I was able to fix the crash by disabling `__structuredAttrs` added in https://github.com/NixOS/nixpkgs/pull/526359

```nix
gimp = pkgs.gimp.overrideAttrs (_: {
   __structuredAttrs = false;
});
```
