From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: AttributeError: 'NoneType' object has no attribute 'replace'
Date: Tue, 05 Aug 2025 13:20:02 +0000
Message-ID: <431135.c3155190618@nixpkgs.nixlore.dev>
In-Reply-To: <431135@nixpkgs.nixlore.dev>
References: <431135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431135#issuecomment-3155190618
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By any chance did you try configuring Anki with home-manager? A bug was recently fixed in the home-manager module for when no language is specified. Regardless, it's probably the same issue. The Anki settings DB says that it isn't Anki's first time starting but there is also no language set. If you don't have config to lose, you can just delete ~/.local/share/Anki2/prefs21.db. If you're using home-manager, you can either update your home-manager input or set`programs.anki.language` to something.
Another way that might work is launching Anki with something like `anki --language en_US` and then going into Anki's settings, setting a language and saving.
