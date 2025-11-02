From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {electron-source.electron_39,electron_39-bin,electron-chromedriver_39}: init at 39.0.0
Date: Sun, 02 Nov 2025 09:31:18 +0000
Message-ID: <456415.rc2484586115@nixpkgs.nixlore.dev>
In-Reply-To: <456415.rc2482839439@nixpkgs.nixlore.dev>
References: <456415@nixpkgs.nixlore.dev> <456415.rc2482839439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456415#discussion_r2484586115
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -624,7 +624,7 @@ let
>  
>          mkdir -p third_party/jdk/current/bin
>        ''
> -      + lib.optionalString (chromiumVersionAtLeast "142") ''
> +      + lib.optionalString (!isElectron && chromiumVersionAtLeast "142") ''

Thank you for the hint. I don't think it makes sense to mix up the lastchange portions before we have a unified format for declaring the source tree, so I added the equivalent in the electron derivation.
