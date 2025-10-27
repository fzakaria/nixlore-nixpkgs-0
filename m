From: "railwhale" <railwhale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/facter: fix conflict with `readOnlyPkgs`
Date: Mon, 27 Oct 2025 18:48:38 +0000
Message-ID: <456076.c3452809289@nixpkgs.nixlore.dev>
In-Reply-To: <456076@nixpkgs.nixlore.dev>
References: <456076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456076#issuecomment-3452809289
X-GitHub-Login: railwhale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ...the read-only module would define a readOnly option that can be tested for. How does this sound? Basically this would the same check I that did with `options ? virtualisation.test` but in a proper way.

Would this be something like `nixpkgs.pkgs.readOnly = true`?

and then in modules like this one, 
```nix
nixpkgs = mkIf !nixpkgs.pkgs.readOnly { ...stuff; };
```
