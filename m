From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] types.attrList: init
Date: Mon, 04 May 2026 08:52:50 +0000
Message-ID: <510698.c4369523144@nixpkgs.nixlore.dev>
In-Reply-To: <510698@nixpkgs.nixlore.dev>
References: <510698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510698#issuecomment-4369523144
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we still want order exposed through valueMeta. Since currently it is hard to intersperse argv and flags (for my usecase at least).

ideally to construct a command like `nix --extra-experimental-features 'nix-command flakes' flake show --json` we would want to construct something like:

```
process.argv = [
  (lib.getExe pkgs.nix)
  (lib.mkOrder 1100 "flake")
  (lib.mkOrder 1101 "show")
];

process.flags = {
  extra-experimental-features = lib.mkOrder 1050 "nix-command flakes";
  json = true; # default flags order of 1500
};
```

but currently I cannot get the order out of valueMeta to apply that when converting from flags to argv?
