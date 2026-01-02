From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networking: TOCTOU bug in wpa_supplicant script
Date: Fri, 02 Jan 2026 08:56:57 +0000
Message-ID: <476115.c3704782120@nixpkgs.nixlore.dev>
In-Reply-To: <476115@nixpkgs.nixlore.dev>
References: <476115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476115#issuecomment-3704782120
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the default behaviour (`networking.wireless.autoDetectInterfaces = true`) is not (and not meant to be) foolproof: we could probably order `wpa_supplicant` a little later to make this less likely to occur, but in general what happens is not well-defined.

The proper solution is to specify the interface wpa_supplicant will bind to like this: `networking.wireless.interfaces = [ "wlp3s0" ]`. Alternatively, you can disable the interface renaming (`networking.usePredictableInterfaceNames`), which is pretty useless on a desktop or laptop with a single interface.
