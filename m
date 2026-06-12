From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: place globals first in rendered config
Date: Fri, 12 Jun 2026 20:19:00 +0000
Message-ID: <526068.c4695013482@nixpkgs.nixlore.dev>
In-Reply-To: <526068@nixpkgs.nixlore.dev>
References: <526068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526068#issuecomment-4695013482
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point about nonEmptyListOf, I forgot about that and didn't check. If it was just that I would say yeah maybe we don't need to treat this, however as you noted a bunch of these specialized options (for example auth_mechanisms with the booleanList type) are listOf in which case you can set an empty list (for example auth_mechanisms = []). Now I remember the original reason for having nonEmptyListOf was that it is ambiguous as to whether the empty list should mean "no sections" or "an option set to a space-separated list of no values". This wouldn't be an issue with booleanList or anything else where the type is set explicitly, therefore if we allow an empty list in a specialized option I would say it should be formatted as setting an option to empty, so that e.g. auth_mechanisms = [] indeed sets auth_mechanisms instead of silently doing nothing.
