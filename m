From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wezterm: may not send notifications on macos due to being unsigned
Date: Fri, 24 Jul 2026 13:26:27 +0000
Message-ID: <545211.c5070365562@nixpkgs.nixlore.dev>
In-Reply-To: <545211@nixpkgs.nixlore.dev>
References: <545211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545211#issuecomment-5070365562
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not really nixpkgs-fixable. the crash version of this was fixed here (bundling issue, see nixos/nixpkgs#397866), but the underlying notification failure itself is expected: wez confirmed upstream that UNUserNotificationCenter needs a real Developer ID signature, and unsigned/nix builds can't get that (wezterm/wezterm#6731). his suggested fix was to gate the notification call to no-op when unsigned rather than error, but that hasn't landed as far as I can tell. worth flagging upstream to check if that gating landed, since that's the real fix here, not something nixpkgs packaging can solve.

cc @bew
