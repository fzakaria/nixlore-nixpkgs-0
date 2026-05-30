From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: place globals first in rendered config
Date: Sat, 30 May 2026 20:49:14 +0000
Message-ID: <526068.r4395941502@nixpkgs.nixlore.dev>
In-Reply-To: <526068@nixpkgs.nixlore.dev>
References: <526068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526068#pullrequestreview-4395941502
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW as you have it implemented right now I believe lists of k=v are ordered incorrectly, and with my suggestion (which treats lists as primitive values), lists of sections will be ordered incorrectly.

That we have to deal with lists here is the problem, because we do not 1:1 translate lists into the config syntax. A Nix list value, which is what you're checking in isPrimitiveValue via formatAttrsOrdered, might represent a single k=v line (for strings), or a list of k=v lines, or a list of {} blocks, or a mix (!) of k=v lines or {} blocks. In the latter case you can't decide at all whether it is a primitive value or not. You want your logic to decide on what is actually emitted in the config and not what the Nix value abstraction is.

I would drop formatAttrsOrdered because it won't handle lists correctly, and instead add a parameter to formatKeyValue that toggles between only printing primitive values or {} blocks. Then when you're handling a list value you just pass it through (or if the lists represents a k=value1 value2 ... list of strings, then only output it in primitives mode, while when handling attrs you run formatKeyValue over everything twice, once with it only outputting primitive values, once only outputting {} blocks.
