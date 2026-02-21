From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: allow hostName to be an FQDN
Date: Sat, 21 Feb 2026 16:58:43 +0000
Message-ID: <465155.c3939091008@nixpkgs.nixlore.dev>
In-Reply-To: <465155@nixpkgs.nixlore.dev>
References: <465155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465155#issuecomment-3939091008
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I'm feel like I'm missing something:

* we have fqdn & hostName to allow the cases of both setting hostName to an fqdn and using hostName/domain for that. Is the reason to keep both to make the transition easier (but deprecate the latter) or is there a technical reason to keep both?
* this notion of `tryEval config.networking.fqdn` is pretty awkward: if it throws, that'd be an indication that it's in an invalid state, but given we have tryEval this isn't the case? Wouldn't it be better to set it to `null` and wherever we assume a non-null `fqdn`, the module should throw by itself?
