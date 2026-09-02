From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hatchling: 1.31.0 -> 1.32.0
Date: Wed, 02 Sep 2026 20:21:50 +0000
Message-ID: <554653.c5515860608@nixpkgs.nixlore.dev>
In-Reply-To: <554653@nixpkgs.nixlore.dev>
References: <554653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554653#issuecomment-5515860608
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The prevailing pattern for this seems to be to use `overridePythonAttrs` instead of `override`, in combination with either a `self` let binding or passing itself as a function argument. Since the latter already has two patterns in use I don't care so much about it, but maybe this should use `overridePythonAttrs` for consistency with many other Python packages?

That's the prevailing pattern, but I understand we're not supposed to be introducing new uses of `overridePythonAttrs`: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#overrideattrs-and-overridepythonattrs.

Indeed that text is much stronger than I'd remembered, and, quoting https://github.com/NixOS/nixpkgs-vet/issues/205#issuecomment-4509655350, it "absolutely was intended to be a rule". That comment also has some more context about why it's a blanket rule rather than providing exceptions in circumstances such as this one.
