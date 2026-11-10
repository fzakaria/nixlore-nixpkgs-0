From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add extraArgs for wpa_supplicant
Date: Tue, 10 Nov 2026 23:34:32 +0000
Message-ID: <585389.c6782279737@nixpkgs.nixlore.dev>
In-Reply-To: <585389@nixpkgs.nixlore.dev>
References: <585389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585389#issuecomment-6782279737
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having a top-level networking.wireless.extraArgs feels horrible when there is a networking.wireless.iwd.settings and a networking.wireless.extraConfig already;


The change itself is pretty harmless and looks good. I'm not sure how I feel about the wpaSupplicant namespace, though.

I think the problem is that iwd shouldn't have been put under the `networking.wireless` namespace to begin with: `networks` and many other options are not backend-agnostic and iwd completely ignores them. 

I have been thinking about renaming `networking.wireless` to something else, like `services.wpa_supplicant` to solve this mess (and also the `networking.supplicant` affair), though the current name is more friendly towards new users. Maybe we should keep `networking.wireless` but move everything under wpaSupplicant?
