From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsncd: /var/run/nscd/socket cannot be created
Date: Sat, 23 Aug 2025 10:13:19 +0000
Message-ID: <432251.c3216671360@nixpkgs.nixlore.dev>
In-Reply-To: <432251@nixpkgs.nixlore.dev>
References: <432251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432251#issuecomment-3216671360
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try:
```nix
nixpkgs.overlays = [ (final: prev: {
  gdm = prev.gdm.overrideAttrs (old: {
    mesonFlags = old.mesonFlags or [] ++ [
      (lib.mesonOption "run-dir" "/run/gdm")
    ];
  });
})];
```
?

Edit: fixed path to be `/run/gdm`, not `/run`
Edit 2: added missing `;`
