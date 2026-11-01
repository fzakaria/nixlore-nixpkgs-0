From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm_1_12: init at 1.12.0
Date: Sun, 01 Nov 2026 11:46:30 +0000
Message-ID: <581676.c6557500025@nixpkgs.nixlore.dev>
In-Reply-To: <581676@nixpkgs.nixlore.dev>
References: <581676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581676#issuecomment-6557500025
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed the fixed patch here: https://github.com/oddlama/nixpkgs/tree/update/kanidm_1_12

> I would like to understand what these patches are solving that can't be solved via migrations. Also whether it wouldn't be possible to at least move closer towards migrations.

all the patches do is enable provisioning of oauth2 secret values and the idm_admin password. all other things are done via the supported kanidm API and are not related to these patches at all. Kandim always wants to be the source of truth for the secrets while declarative nix configs want to do the same so that's where the conflict comes from i guess. It's probably a good idea to look at migrations for kanidm provision instead of using the API, but they cannot solve the issue with the secrets.

Theoretically if kandim would support hashes for basic secrets (like authelia) we could get rid of the patches. Would be great if we could get that upstream, but I'm not sure if that will ever be realized at this time.
