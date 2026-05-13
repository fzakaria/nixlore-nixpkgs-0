From: "tembleking" <tembleking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zeroclaw: 0.5.1 -> 0.7.5; update maintainer
Date: Wed, 13 May 2026 11:27:34 +0000
Message-ID: <519665.c4440446682@nixpkgs.nixlore.dev>
In-Reply-To: <519665@nixpkgs.nixlore.dev>
References: <519665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519665#issuecomment-4440446682
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! I tested your build and noticed the web dashboard doesn't load, the gateway returns "Web dashboard not available" (503).

The issue: `postInstall` is missing. The binary auto-detects `web/dist` relative to its own path (`<binary_dir>/web/dist`), but without a `postInstall` stanza the frontend assets aren't placed next to the installed binary.

Adding this fixes it:
```nix
postInstall =
  let
    zeroclaw-web = callPackage ./zeroclaw-web { inherit (finalAttrs) src version; };
  in
  ''
    mkdir -p $out/bin/web
    ln -s ${zeroclaw-web} $out/bin/web/dist
  '';
```
I verified locally, after this change the dashboard works. Closing my PR (#519312) in favour of yours since the stub approach is cleaner.
