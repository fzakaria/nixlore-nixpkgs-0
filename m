From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postfix: run `postmap` with `-o` in the setup
Date: Sun, 22 Nov 2026 13:49:37 +0000
Message-ID: <591665.c7080089921@nixpkgs.nixlore.dev>
In-Reply-To: <591665@nixpkgs.nixlore.dev>
References: <591665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591665#issuecomment-7080089921
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that line `postmap /var/lib/postfix/conf/${to}` writes thru the root-owned symlink, which wouldn't even work with dropped privileges, while postfix reads thru user _thru_ the symlink - in our base case, the nix store's root owner. that assumption breaks down in my case of mounted stores.
so while i could add some conditional, i'm not really sure what case we should carve out here where we _would_ make proper use of the drop here.

fwiw, our [`postalias`](https://github.com/NixOS/nixpkgs/blob/65378f632a4096229800582d1c971da6ba9befc6/nixos/modules/services/mail/postfix.nix#L750) line explicitly skips the privilege drop as well.
