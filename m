From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/acme: automatic certificate renewal fails with outdated .lego files
Date: Sun, 12 Oct 2025 11:21:08 +0000
Message-ID: <448921.c3394192079@nixpkgs.nixlore.dev>
In-Reply-To: <448921@nixpkgs.nixlore.dev>
References: <448921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448921#issuecomment-3394192079
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue might be that the cert lego is attempting to renew is fully expired (since May), and that is causing issues. I think the ARI from let's encrypt is (rightly) informing lego that the cert needs renewed, but indeed it is not "current". If be curious if the serial of the expired cert matches the serial returned in that ARI error.

> (I think the update itself is not the root cause, it just triggers a restart for renewal units and that's when I see them failing.)

Are you saying that if you now manually trigger a renewal it will fail again? If so, then my theory doesn't really stand.
