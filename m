From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netdata: no local dashboard
Date: Wed, 03 Jun 2026 21:22:20 +0000
Message-ID: <527521.c4616824394@nixpkgs.nixlore.dev>
In-Reply-To: <527521@nixpkgs.nixlore.dev>
References: <527521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527521#issuecomment-4616824394
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Side note, you can disable the rust build like this.

```nix
services.netdata.package = pkgs.netdata.override {
  withOtel = false;
  withSystemdJournal = false;
};
```

https://github.com/NixOS/nixpkgs/blob/59a8d069a0734c763e712db48a0b7eab6a9c1a3f/pkgs/tools/system/netdata/default.nix#L356-L378
