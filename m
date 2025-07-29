From: "TheCataliasTNT2k" <TheCataliasTNT2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: module overwrites settings
Date: Tue, 29 Jul 2025 09:31:50 +0000
Message-ID: <428808.c3131537730@nixpkgs.nixlore.dev>
In-Reply-To: <428808@nixpkgs.nixlore.dev>
References: <428808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428808#issuecomment-3131537730
X-GitHub-Login: TheCataliasTNT2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can see, that depends on the route you are sending the request to.
E.g. `/rest/config/defaults/ignores` does not have a `PATCH`, in contrast to `/rest/config/folders/*id*`.

So you might need to split up the config into smaller parts, and choose the correct method for each one.

However, this is definitely an issue for the gui settings, because it overwrites other things in these settings. The `guiAddress` gets also changed, but because I provide it via the CLI, it still works.
The `PUT` request also changes the API key, which in fact may lead to problems (not for me though, I do not care about the API).
