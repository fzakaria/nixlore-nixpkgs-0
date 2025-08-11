From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flameshot: 12.1.0-unstable-2025-05-04 -> 13.0.1
Date: Mon, 11 Aug 2025 11:16:15 +0000
Message-ID: <431307.c3174296769@nixpkgs.nixlore.dev>
In-Reply-To: <431307@nixpkgs.nixlore.dev>
References: <431307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431307#issuecomment-3174296769
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acid-bong I believe I have found the issue. 
I noticed that it's specifically the Qt5 versions of the new derivations that fail to build locally (do all packages fail to build in the `nixpkgs-review` if some fail?)

I examined the derivation of those files, and noticed this line:
`("__sandboxProfile","(allow file-read* (subpath \"/usr/share/icu\"))\n")`.  Then I went to check `qtbase` for Qt5 and indeed, they explicitly allow for reading files from that directory [there](https://github.com/NixOS/nixpkgs/blob/1e114fffce954b99d43e75344805bacf9feffa57/pkgs/development/libraries/qt-5/modules/qtbase.nix#L187C7-L191C10), which comes into conflict with sandboxing. Does that look correct?
