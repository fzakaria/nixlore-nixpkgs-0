From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: implement the (re)mount logic in rust in nixos-init and improve mutable state behaviour
Date: Sat, 20 Jun 2026 02:58:00 +0000
Message-ID: <533343.r4536363630@nixpkgs.nixlore.dev>
In-Reply-To: <533343@nixpkgs.nixlore.dev>
References: <533343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533343#pullrequestreview-4536363630
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It is acting as I expect it to:

1. `run0 rm /etc/nixos/nixpkgs`
2. nixos-rebuild .......
3. ls /etc/nixos

and the symlink is back.

Then it also didn't mess with NetworkManager, which is another worry I have with `/etc` things, as if I enable an immutable `/etc`, nm doesn't work as it cannot place files in `/etc`. 

Same thing when I restart my computer. It places the `/etc/nixos/nixpkgs` symlink back, and wifi still works.

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
