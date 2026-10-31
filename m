From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpclient: 2.6.5 -> 3.0.5
Date: Sat, 31 Oct 2026 02:26:42 +0000
Message-ID: <573002.c6537777675@nixpkgs.nixlore.dev>
In-Reply-To: <573002@nixpkgs.nixlore.dev>
References: <573002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573002#issuecomment-6537777675
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into the behavior with XDG.

This appears to be an xdg-utils bug: xdg-mime reads the Niri-specific override but writes changes to the lower-priority mimeapps.list. gpclient 3.x checks that its handler registration took effect and fails when it hasn't. Your workaround fixes the effective setting.

There's not much we can do about it in nixpkgs. A proper fix belongs to xdg-utils or gplient itself. Maybe worth reporting the issue to either of them.

So I will merge this PR.
