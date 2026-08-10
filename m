From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphone: Creates Broken Desktop Entry
Date: Mon, 10 Aug 2026 18:26:57 +0000
Message-ID: <551204.c5244301395@nixpkgs.nixlore.dev>
In-Reply-To: <551204@nixpkgs.nixlore.dev>
References: <551204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551204#issuecomment-5244301395
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think getting rid of the functionality makes the most sense tbh. Config options like "start minimized" should really live under ~/.config` or `~/.local/share/linphone` and not in the `.desktop` file. Giving sandboxed apps write access to `~/.local/share/applications` is also problematic due to the potential of sandbox escapes. (not that linphone is sandboxed in nixpkgs, but it's another reason as to why this behavior shouldn't be relied upon).

I added a patch to the update PR that addresses this: https://github.com/NixOS/nixpkgs/pull/549923
