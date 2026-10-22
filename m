From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xray: 26.9.9 -> 26.10.31
Date: Thu, 22 Oct 2026 21:47:40 +0000
Message-ID: <576986.c6352044694@nixpkgs.nixlore.dev>
In-Reply-To: <576986@nixpkgs.nixlore.dev>
References: <576986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576986#issuecomment-6352044694
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't look like this actually has any code changes to stop trusting the eMudhra certs.
Translated release notes say:
> This build is compiled using Go 1.27.3 to ensure that the problematic certificates are filtered out, even if the operating system's own CA store has not yet been updated.

It should either use the (fixed) system cert store or a (fixed) go embedded one (IDK how it handle certs, if it uses system store or go embeds them).

Not against the version bump itself, just not sure whether it has security issues as we build it RN.
