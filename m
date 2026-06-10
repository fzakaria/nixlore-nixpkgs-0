From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: place globals first in rendered config
Date: Wed, 10 Jun 2026 19:43:09 +0000
Message-ID: <526068.c4673815184@nixpkgs.nixlore.dev>
In-Reply-To: <526068@nixpkgs.nixlore.dev>
References: <526068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526068#issuecomment-4673815184
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

removed `null` from the primitive values, having an empty list returned for `thing = null;` means it just gets flattened and nothing is put in the config file (that check in `isPrimitive` was already useless with the `if v == null` check in `formatKeyValue` / `formatPrimitive`)

and fwiw, I'm also `diff`ing my own config against this to validate that the only thing this PR changes is ordering (and removing unnecessary newlines)
