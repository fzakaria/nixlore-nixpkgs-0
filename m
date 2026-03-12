From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/trivial-builders: use structuredAttrs instead of passAsFile
Date: Thu, 12 Mar 2026 15:53:58 +0000
Message-ID: <498935.c4047886994@nixpkgs.nixlore.dev>
In-Reply-To: <498935@nixpkgs.nixlore.dev>
References: <498935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498935#issuecomment-4047886994
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `structuredAttrs` enabled, the `<var>Path` file/variable is not available. We should also not need it because things like large strings are then properly passed via the `.attrs.sh` file anyway.

The PRs I made this week regarding `passAsFile` that are not individual packages are all changes I needed* for a`structuredAttrs`-by-default build of my desktop system.

(*) Except cases like formatters/writers where I adapted all instead of the ones that my build used.
