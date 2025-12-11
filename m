From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: don't perform postgresql-setup when in standby mode
Date: Thu, 11 Dec 2025 12:58:37 +0000
Message-ID: <469863.c3641807651@nixpkgs.nixlore.dev>
In-Reply-To: <469863@nixpkgs.nixlore.dev>
References: <469863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469863#issuecomment-3641807651
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So instead of disabling the postgresql-setup service, should we instead check for the presence of the `standby.signal` file as the first thing? If it's present, we exit the postgresql-setup script immediately. If it's not, we proceed.
