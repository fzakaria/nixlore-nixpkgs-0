From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 15.0.3 -> 15.0.4
Date: Thu, 09 Jul 2026 14:55:04 +0000
Message-ID: <539984.c4926408188@nixpkgs.nixlore.dev>
In-Reply-To: <539984@nixpkgs.nixlore.dev>
References: <539984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539984#issuecomment-4926408188
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests pass for me, it seems you probably do not have auto-allocate-uids on your build host enabled, which seem required for the tests given the error.

Can you retry the NixOS tests with this enabled on your build host?

```nix
  nix.settings = {
    system-features = [ "uid-range" ];
    auto-allocate-uids = true;
    extra-experimental-features = [
      "cgroups"
      "auto-allocate-uids"
    ];
  };
```

Thanks!
