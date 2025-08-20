From: "amusingimpala75" <amusingimpala75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: allow withXwidgets when on darwin with NS
Date: Wed, 20 Aug 2025 03:57:20 +0000
Message-ID: <435130.c3204100433@nixpkgs.nixlore.dev>
In-Reply-To: <435130@nixpkgs.nixlore.dev>
References: <435130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435130#issuecomment-3204100433
X-GitHub-Login: amusingimpala75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah when I ran `nixpkgs-review` it initially failed a build of `emacs-nox` until I guarded the withXwidgets value behind withNS as well (so `(stdenv.isDarwin && withNS)` instead of just `stdenv.isDarwin` for both the default value and the assertion), but I don't know if one would even want to build `emacs-nox` targeting Darwin so it might not matter.

Other than that I think you have pretty much the same thing as I did. 

Side note: I do think it's funny that after who knows how long of xwidgets not working on Darwin we both went to PR it within a few hours of each other lol. Great minds think alike as they say
