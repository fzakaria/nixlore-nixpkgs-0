From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: nixpkgs ships unstable version
Date: Mon, 14 Sep 2026 14:12:39 +0000
Message-ID: <563105.c5665357467@nixpkgs.nixlore.dev>
In-Reply-To: <563105@nixpkgs.nixlore.dev>
References: <563105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563105#issuecomment-5665357467
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The maintenance burden of EOL Qt5 is much worse in nixpkgs than in Flathub/AppImages, because those can effectively say:

"This application needs an old Qt stack. Fine, we'll ship that old stack inside the application sandbox/bundle."

Whereas nixpkgs has a much stronger incentive to avoid maintaining an EOL framework stack. Nix can of course have Qt5 and Qt6 coexist, but the Qt5 packages still have to be maintained and kept building against the rest of the rolling nixpkgs ecosystem.

So I don't think the fact that Flathub continues to ship Krita 5 (which may be the more stable/legacy option, but is technically outdated) is, by itself, a good reason to keep Krita 5 in nixpkgs. The two packaging models have very different maintenance costs.

If you prefer to use the stable/legacy version, there are good options available. IMO, having Krita 6 available in nixpkgs is also beneficial to its development, since wider adoption means more users testing it, reporting bugs, and potentially contributing fixes. Avoiding Krita 6 entirely could make that feedback loop slower.
