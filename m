From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium: init at 0.20.3
Date: Fri, 24 Apr 2026 12:47:51 +0000
Message-ID: <498572.rc3137773056@nixpkgs.nixlore.dev>
In-Reply-To: <498572.patch.25855500341b@nixpkgs.nixlore.dev>
References: <498572@nixpkgs.nixlore.dev> <498572.patch.25855500341b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572#discussion_r3137773056
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
> @@ -153,16 +155,18 @@ stdenv.mkDerivation {
>          gtk4
>          libkrb5
>        ];
> -
> +      browserName = chromium.browser.meta.mainProgram;

thought: I think this might be an anti-pattern? I remember getting similar feedback on other packages a while back. Maybe we should just hardcode it based on the variant to keep things simple. Similarly to how it is handled in `chromium/browser.nix`
