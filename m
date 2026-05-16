From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: can't compile from source when sandboxed on aarch64-darwin (Tahoe)
Date: Sat, 16 May 2026 14:17:09 +0000
Message-ID: <520441.c4467103135@nixpkgs.nixlore.dev>
In-Reply-To: <520441@nixpkgs.nixlore.dev>
References: <520441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520441#issuecomment-4467103135
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can fix it by adding to extra-sandbox-paths:

```nix
  nix.settings = {
    sandbox = true;
    extra-sandbox-paths = [
      "/private/etc/ssl/certs/"
      "/private/etc/static/ssl/certs/"
    ];
  }
```

though I've not managed to figure out why this wasn't necessary in Sequoia, or a nicer way of fixing it within the emacs package itself.
