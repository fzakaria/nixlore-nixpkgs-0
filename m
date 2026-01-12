From: "Technius" <Technius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pgbackrest: Default configuration issues
Date: Mon, 12 Jan 2026 20:50:19 +0000
Message-ID: <431640.c3740433914@nixpkgs.nixlore.dev>
In-Reply-To: <431640@nixpkgs.nixlore.dev>
References: <431640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431640#issuecomment-3740433914
X-GitHub-Login: Technius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if it matters whether `pgbackrest stanza-create` is run before the timer or not, but it would be useful to have a one-shot service that creates the stanza and then runs `pgbackrest check` as [suggested in the documentation](https://pgbackrest.org/user-guide.html#quickstart/check-configuration). This would help identify potential permissions/configuration problems immediately after running `nixos-rebuild`, rather than at the time where the timer is triggered.
