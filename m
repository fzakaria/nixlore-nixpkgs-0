From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: Rebuild fails if using postgresql
Date: Sun, 14 Jun 2026 10:56:35 +0000
Message-ID: <531313.c4701527626@nixpkgs.nixlore.dev>
In-Reply-To: <531313@nixpkgs.nixlore.dev>
References: <531313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531313#issuecomment-4701527626
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't just blindly add `postgresql.service` as dependency, this would break when people deploy an instance with a remote database (not the After=, but the Requires= part).

Right now the code only does so when `services.nextcloud.database.createLocally = true;` which is the intended behavior.
