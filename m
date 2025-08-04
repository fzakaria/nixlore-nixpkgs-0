From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: start vconsole-setup service after local-fs.target
Date: Mon, 04 Aug 2025 11:48:32 +0000
Message-ID: <430883.c3150288778@nixpkgs.nixlore.dev>
In-Reply-To: <430883@nixpkgs.nixlore.dev>
References: <430883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430883#issuecomment-3150288778
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is the correct fix. the whole point of `systemd-vconsole-setup` is to run early.

This will break things like https://github.com/systemd/systemd/blob/948b186f46d338c9cb7932816f334fd85a4ea6dd/units/systemd-ask-password-console.service#L17

Could you please provide a minimal reproducer of the issue instead?

I tried reproducing with copying from your config this:

```
  # Console fonts
  console = {
    font = "ter-124b";
    keyMap = "us";
    packages = with pkgs; [
      terminus_font
    ];
  };
```

but no luck. it just works for me 🤷 

Are you doing anything in your setup related to  Impermenance or having your `/etc` on a different partition or something weird like that?
