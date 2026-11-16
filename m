From: "hekazu" <hekazu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raphael-xiv: 0.28.6 -> 0.29.2
Date: Mon, 16 Nov 2026 23:54:28 +0000
Message-ID: <589181.c6933051630@nixpkgs.nixlore.dev>
In-Reply-To: <589181@nixpkgs.nixlore.dev>
References: <589181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589181#issuecomment-6933051630
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirming @keenanweaver, `wrapGAppsHook3` does build the necessary `PATH` so that we do not need to separately invoke `autoPatchelfHook` afterwards, so we can leave all of that out.

Will now try what happens if `libGL` and `wayland` dependencies are removed just to be sure. I think I tested these already in an earlier stage of the build, but it doesn't hurt to confirm.

EDIT: As for what machine I am on, I'm on NixOS. It may just be that this hook is doing a lot of heavy lifting now to make things work, and I need to iterate and see where we end up with it.
