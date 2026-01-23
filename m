From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] various: move qt6 applications to by-name (easy cases)
Date: Fri, 23 Jan 2026 19:09:15 +0000
Message-ID: <476463.rc2722488063@nixpkgs.nixlore.dev>
In-Reply-To: <476463.patch.2c491b52f7f2@nixpkgs.nixlore.dev>
References: <476463@nixpkgs.nixlore.dev> <476463.patch.2c491b52f7f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476463#discussion_r2722488063
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wireshark/package.nix b/pkgs/by-name/wi/wireshark/package.nix
> @@ -49,14 +49,14 @@
>    zstd,
>  
>    withQt ? true,
> -  qt6 ? null,
> +  qt6,
>  }:
>  let
> +  libpcap' = libpcap.override { withBluez = stdenv.hostPlatform.isLinux; };

I missed this previously, can you also put this on the top?
```suggestion
  qt6,
  libpcap' ? libpcap.override { withBluez = stdenv.hostPlatform.isLinux; },
}:
let
```
