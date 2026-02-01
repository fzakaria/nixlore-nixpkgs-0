From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tauri: gstreamer plugin for asset protocol
Date: Sun, 01 Feb 2026 11:22:11 +0000
Message-ID: <483356.c3830905090@nixpkgs.nixlore.dev>
In-Reply-To: <483356@nixpkgs.nixlore.dev>
References: <483356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483356#issuecomment-3830905090
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a question regarding a build failure I am experiencing right now while testing my new derivation on darwin using GitHub Actions. It is the same as can be observed in [#479590 (comment)](https://github.com/NixOS/nixpkgs/pull/479590#issuecomment-3828329619). To my ignorant eye it looks like this PR could be the cause to the error, as it is the only recent one touching tauri hooks. Please excuse me if I am wrong, it just looks related to me so I figured..

The log says it cannot parse the setup hook. I'm terribly sorry if this PR is at fault. I cannot build for darwin, but seeing the contents of the failing setup hook may help shine a light on the broken syntax.

```
/nix/store/hb7a7mc8yhnrmada9qr7mxs9jic8jk48-tauri-hook/nix-support/setup-hook: line 110: syntax error near unexpected token `}'
```

@JuliusFreudenberger can you try adding `dontTauriFixup = stdenv.hostPlatform.isDarwin;` to your build derivation to see if that fixes it? Nothing besides the empty `preFixupPhase` should end up in the Darwin hook. But maybe we need to exclude that as well.

BTW, I forgot to add `dontTauriFixup` to the documentation.
