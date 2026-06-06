From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: place globals first in rendered config
Date: Sat, 06 Jun 2026 19:15:26 +0000
Message-ID: <526068.r4443610881@nixpkgs.nixlore.dev>
In-Reply-To: <526068@nixpkgs.nixlore.dev>
References: <526068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526068#pullrequestreview-4443610881
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh nice, you did do it for the mixed case as well. Great!

If you want to fix this as well: I just looked it up, and I think lists of primitive values should always be expanded to one definition, like lists of strings are, because it sounds like otherwise it will error:

> In some situations Dovecot may also return an error if it detects that the same setting is being ambiguously set by multiple matching filters.

(https://doc.dovecot.org/2.4.4/core/settings/syntax.html#connection-filters)

For example `k = [/foo /bar];` should give `k = /foo /bar` in the output.
