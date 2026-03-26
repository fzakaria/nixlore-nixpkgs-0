From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser{,-bin}: rename old pkg, build from source
Date: Thu, 26 Mar 2026 15:26:13 +0000
Message-ID: <503470.rc2995808512@nixpkgs.nixlore.dev>
In-Reply-To: <503470.rc2991548295@nixpkgs.nixlore.dev>
References: <503470@nixpkgs.nixlore.dev> <503470.rc2991548295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503470#discussion_r2995808512
X-GitHub-Login: Mynacol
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

The upstream build configs explicitly disable the crashreporter, which we replicate by specifying `crashreporterSupport = false`. Upstream does not specify anything regarding geolocation or webrtc support in the build configs. Setting it here might change our binary.
