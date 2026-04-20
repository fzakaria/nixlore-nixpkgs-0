From: "krystianhub" <krystianhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/chrony: add pool support
Date: Mon, 20 Apr 2026 14:15:33 +0000
Message-ID: <469195.c4281533298@nixpkgs.nixlore.dev>
In-Reply-To: <469195@nixpkgs.nixlore.dev>
References: <469195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469195#issuecomment-4281533298
X-GitHub-Login: krystianhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I just noticed that the **nixos-unstable** branch now includes the following logic:

```nix
    ${lib.concatMapStringsSep "\n" (
      server:
      (if lib.strings.hasInfix "pool" server then "pool " else "server ")
      + server
      + " "
      + cfg.serverOption
      + lib.optionalString (cfg.enableNTS) " nts"
    ) cfg.servers}
``` 

I’m not exactly a fan of this, since it requires the domain name to contain "pool". That said, I think it'll do for now.
