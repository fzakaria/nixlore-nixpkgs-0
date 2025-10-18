From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winboat: init at 0.8.7
Date: Sat, 18 Oct 2025 20:18:49 +0000
Message-ID: <451068.rc2442587098@nixpkgs.nixlore.dev>
In-Reply-To: <451068.patch.4fdc48ee7d9f@nixpkgs.nixlore.dev>
References: <451068@nixpkgs.nixlore.dev> <451068.patch.4fdc48ee7d9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451068#discussion_r2442587098
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winboat/package.nix b/pkgs/by-name/wi/winboat/package.nix

Nit: `passthru` is usually for attributes that shouldn't affect the build/change the derivation. In this case we do want it to affect the derivation, so we could just rename `guestDrv` to `guest-server`.


```suggestion
  guest-server = pkgsCross.mingwW64.callPackage ./guest-server.nix { };
```
