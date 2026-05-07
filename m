From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso: re-sign with stable identifier so macOS Accessibility persists across rebuilds
Date: Thu, 07 May 2026 19:45:34 +0000
Message-ID: <517790.c4400528011@nixpkgs.nixlore.dev>
In-Reply-To: <517790@nixpkgs.nixlore.dev>
References: <517790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517790#issuecomment-4400528011
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this. I'm also using espanso from home-manager on aarch64-darwin -- I have to admit that I've never noticed the silent breakage you mention (espanso continues working), but I do have to do the "remove from Accessibility -> enable Accessibility" dance with nearly every nix-darwin switch.

> /usr/bin/codesign -f -s - -i com.federicoterzi.espanso \

Won't using this abs path require sandbox changes? Any chance you've tested with "codesign from sigtools` as @reckenrode mentioned in the issue you linked?

Regarding the fixupHook -- are there other apps suffering from the same issue that come to mind? Alacritty for me.

It sounds like this is not an issue with existing solutions elsewhere in nixpkgs? cc @NixOS/darwin-maintainers
