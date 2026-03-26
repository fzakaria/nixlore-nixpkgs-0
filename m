From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser{,-bin}: rename old pkg, build from source
Date: Thu, 26 Mar 2026 18:22:17 +0000
Message-ID: <503470.rc2996863401@nixpkgs.nixlore.dev>
In-Reply-To: <503470.rc2991548295@nixpkgs.nixlore.dev>
References: <503470@nixpkgs.nixlore.dev> <503470.rc2991548295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503470#discussion_r2996863401
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mullvad-browser-unwrapped/package.nix b/pkgs/by-name/mu/mullvad-browser-unwrapped/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +        free
> +      ];
> +    };
> +  }).override
> +  {
> +    enableOfficialBranding = true;
> +    drmSupport = false;
> +    crashreporterSupport = false;

In my standard Mullvad Browser, this is the setup for geolocation options:

https://github.com/user-attachments/assets/13542b5c-c93a-419b-9ba4-2397a5be6e27

Having `geolocationSupport = true;` (which is the default with `privacySupport = false;`) will explicitly change that, which is not what we want. We should at least toggle that. See the setting that is set at

https://github.com/NixOS/nixpkgs/blob/52af87695daff77a3926ff91abd17b234b69a629/pkgs/build-support/build-mozilla-mach/default.nix#L267-L281

It does look like `media.peerconnection.enabled` (which is the setting for WebRTC aiui) is enabled in Mullvad Browser (but it is disabled in Tor Browser, presumably because UDP isn't supported by Tor).
