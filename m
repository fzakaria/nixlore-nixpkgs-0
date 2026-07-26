From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wezterm: may not send notifications on macos due to being unsigned
Date: Sun, 26 Jul 2026 20:18:34 +0000
Message-ID: <545211.c5085223306@nixpkgs.nixlore.dev>
In-Reply-To: <545211@nixpkgs.nixlore.dev>
References: <545211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545211#issuecomment-5085223306
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wez confirmed upstream that UNUserNotificationCenter needs a real Developer ID signature

@yvnth it looks like another user disproved this theory a few comments down: https://github.com/wezterm/wezterm/issues/6731#issuecomment-2814202679

I'll see if I can reproduce.

AFAICT #517790 confirms that one must relax the sandbox and use macos' `/usr/bin/codesign` instead of the open-source reimplementations for persistent identifiers to work (ie to not get prompted to re-enable permissions for each update / source change); I'm not sure how relevant it is to this issue.
