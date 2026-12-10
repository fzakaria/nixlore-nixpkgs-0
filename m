From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: move switch inhibitors to Rust
Date: Thu, 10 Dec 2026 13:01:36 +0000
Message-ID: <599980.c7586874859@nixpkgs.nixlore.dev>
In-Reply-To: <599980@nixpkgs.nixlore.dev>
References: <599980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599980#issuecomment-7586874859
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210130136.91ax8j5xXmFFk5Y9RagB19Och0s_TD9mta8fx8vR27c@z>

> I still don't see the benefit here of adding one such check into stc and keeping the others in bash.

It's the only unconditional `preSwitchChecks` entry, so it forces `bash` (and `jq`) into every system which switches. 

For a bit more context, I've been experimenting with an image + sysext switching setup which works without `bash`, leaving this check as the one thing left pulling it in. Though that's only true when patching in #533343 and #570566 as well.
