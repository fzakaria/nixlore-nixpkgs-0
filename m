From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: gate Widevine handling on a widevineSupport flag
Date: Tue, 28 Jul 2026 19:36:46 +0000
Message-ID: <546023.c5108830917@nixpkgs.nixlore.dev>
In-Reply-To: <546023@nixpkgs.nixlore.dev>
References: <546023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546023#issuecomment-5108830917
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I'll fold it into https://github.com/NixOS/nixpkgs/pull/531708 but I still think this is a good change on its own merits

Right now the widevine patch and its gn flag are switched on by checking whether the package is named `chromium`, rather than by asking whether widevine is wanted, which this PR fixes. Any other `mkChromiumDerivation` consumer that builds with `enable_widevine = true` has to duplicate the patch and keep it updated themselves
