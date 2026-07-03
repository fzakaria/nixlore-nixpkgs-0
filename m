From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redlib: 0.36.0-unstable-2025-12-16 -> 0.36.0-unstable-2026-04-24
Date: Fri, 03 Jul 2026 10:05:39 +0000
Message-ID: <520226.c4875074891@nixpkgs.nixlore.dev>
In-Reply-To: <520226@nixpkgs.nixlore.dev>
References: <520226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520226#issuecomment-4875074891
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The new `native-roots.patch` seems to break authentication for me, Redlib never finishes starting up and doesn't accept incoming requests. The following output is just constantly repeated:
> 
> ```
> Jul 03 10:29:52 hp systemd[1]: Started redlib daemon.
> Jul 03 10:29:52 hp redlib[7403]:  ERROR redlib::oauth > [⛔] Failed to create OAuth client: error sending request for uri (https://www.reddit.com/auth/v2/oauth/access-token/loid): client error (Connect). Retrying in 5 seconds...
> Jul 03 10:29:57 hp redlib[7403]:  ERROR redlib::oauth > [⛔] Failed to create OAuth client: error sending request for uri (https://www.reddit.com/auth/v2/oauth/access-token/loid): client error (Connect). Retrying in 5 seconds...
> ```
> 
> I don't know if this is specific to me, but if I comment this out from `cargoPatches` it immediately works and still does after a few days of use. Maybe something to do with [redlib-org/redlib#544](https://github.com/redlib-org/redlib/pull/544)?

I applied this patch on my Redlib instance and so far has been working, so I'm not sure about that.
This specific patch fixes the NixOS tests
