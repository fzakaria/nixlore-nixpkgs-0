From: "ThiagoHaeitmann" <ThiagoHaeitmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-26.05] firefoxpwa-unwrapped: 2.18.2 -> 2.20.1
Date: Sun, 18 Oct 2026 16:42:34 +0000
Message-ID: <570721.c6252441094@nixpkgs.nixlore.dev>
In-Reply-To: <570721@nixpkgs.nixlore.dev>
References: <570721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570721#issuecomment-6252441094
X-GitHub-Login: ThiagoHaeitmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this issue on NixOS 26.05 (x86_64-linux), using Firefox 158.0 and FirefoxPWA 2.20.0 from nixpkgs-unstable.

All my existing PWAs fail immediately during startup with:

```
Missing chrome or resource URL: resource:///modules/WebProtocolHandlerRegistrar.sys.mjs
Missing chrome or resource URL: resource://user/boot.sys.mjs
The installation seems to be incomplete.
```

The Firefox crash report shows `MOZ_CRASH(NS_ERROR_OMNIJAR_CORRUPT)`.

The regular Firefox browser works correctly, and the PWA profiles remain intact. I also verified that the Nix Store integrity check completes without reporting corruption.

This PR appears to address exactly the regression I'm experiencing. Thanks for working on the update!
