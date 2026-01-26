From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dix: 1.4.0 -> 1.4.1
Date: Mon, 26 Jan 2026 09:17:22 +0000
Message-ID: <483473.c3798589811@nixpkgs.nixlore.dev>
In-Reply-To: <483473@nixpkgs.nixlore.dev>
References: <483473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483473#issuecomment-3798589811
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1.4.1 seems to be partially broken? When run in an activation script or pre-switch check as part of a deployment on seven machines, it worked correctly on three but failed on the others. Two of the failures showed only an error but the other three also showed that the entire closure was removed.
>
> ```
> <<< /run/current-system
> >>> /nix/store/rn6dwhpqixdx8jpi316dwc0vif68y8ky-nixos-system-build05-26.05.20260125.16036e9
> CHANGED
> [U*] dix                  1.4.0 -> 1.4.1
> [U.] nixos-system-build05 26.05.20260123.ff1238a -> 26.05.20260125.16036e9
> SIZE: 3.78 GiB -> 3.78 GiB
> DIFF: 169 KiB
> ```
>
> ```
> <<< /run/current-system
> >>> /nix/store/jf1qf4dyjkvx25zg9c2zp68s66zpbvlv-nixos-system-build03-26.05.20260125.16036e9
> error: invalid column type Null at index: 0, name: sum
> ```
>
> full closure and error

Oh man... I *hate* sqlite. I know what the error is, it's just quite hard to fix. Thanks for telling me, I'll get a fix released shortly.
