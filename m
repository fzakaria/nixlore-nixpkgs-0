From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Thu, 23 Oct 2025 17:10:55 +0000
Message-ID: <453372.c3438162209@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3438162209
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even after setting browser.chrome.site_icons=false I started to experience crashes again but I was not able to debug the logs to find a firefox setting to change.

I should also note that installing firefox-bin regardless of if installed through home.packages or through the home manager module for firefox the applications crashes on starting.

I have tested installing firefox using the unwrapped version directly to home.packages on nix home manager without programs.firefox.enable and I still experience crashes.

However when I install firefox-bin-unwrapped to home.packages I do not have crashes.

This leads me to believe that there are issues potential with the firefox-unwrapped build for nix and potentially also issue with the build portion for the wrapper.

This PR will allow you to install firefox wrapped version without build issue #451884 which are from this issue #451884 and this PR #449689. However these issue seem to be unrelated as I have already applied these fixes from these PRs.

On this issue #451884 a many other darwin users are also reporting crashing on firefox versions greater than 144.

@booxter Hopefully this helps.
