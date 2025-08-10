From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sope: 5.12.2 -> 5.12.3, apply patch for CVE-2025-53603
Date: Sun, 10 Aug 2025 18:42:47 +0000
Message-ID: <427687.rc2265396182@nixpkgs.nixlore.dev>
In-Reply-To: <427687.rc2247495987@nixpkgs.nixlore.dev>
References: <427687@nixpkgs.nixlore.dev> <427687.rc2247495987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427687#discussion_r2265396182
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sope/package.nix b/pkgs/by-name/so/sope/package.nix
> @@ -23,6 +23,9 @@ clangStdenv.mkDerivation rec {
>      hash = "sha256-GeJ1o8Juw7jm3/pkfuMqVpfMxKewU6hQmBoPmb0HgTc=";
>    };
>  
> +  patches = [ ./CVE-2025-53603.patch ];

```suggestion
  patches = [
    (fetchpatch {
      name = "CVE-2025-53603.patch";
      url = "https://github.com/Alinto/sope/commit/e954ab0cd254dc1837af690329b04504410cbe63.patch";
      hash = "sha256-F/dexphHH8S90njmTDvm+NZChbKekv78tUgB+VFOsSY=";
    })
  ];
```
