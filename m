From: "ThiagoHaeitmann" <ThiagoHaeitmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa-unwrapped: 2.20.0 -> 2.20.1
Date: Sun, 18 Oct 2026 16:42:53 +0000
Message-ID: <572226.c6252444515@nixpkgs.nixlore.dev>
In-Reply-To: <572226@nixpkgs.nixlore.dev>
References: <572226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572226#issuecomment-6252444515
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
