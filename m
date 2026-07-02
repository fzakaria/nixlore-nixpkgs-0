From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xquartz: Fix (nontrusted) X forwarding and crashloop
Date: Thu, 02 Jul 2026 05:24:45 +0000
Message-ID: <532397.c4862477253@nixpkgs.nixlore.dev>
In-Reply-To: <532397@nixpkgs.nixlore.dev>
References: <532397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532397#issuecomment-4862477253
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I poked enough at the code to confirm that the crash is Darwin only, can only be triggered through a launchd activation socket (so regular `open XQuartz.app` works fine), and that a "proper" fix would belong to `xtrans` and result in mass rebuild for both platforms. I may later post a fix for upstream `xtrans` to avoid this issue, but in the meantime it should be fine as-is for nixpkgs.

Thanks for the work!
