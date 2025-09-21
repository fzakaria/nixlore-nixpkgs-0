From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wavelib: init at 0-unstable-2025-12-12
Date: Sun, 21 Sep 2025 10:03:05 +0000
Message-ID: <444811.rc2366157311@nixpkgs.nixlore.dev>
In-Reply-To: <444811.patch.7ac2830456a3@nixpkgs.nixlore.dev>
References: <444811@nixpkgs.nixlore.dev> <444811.patch.7ac2830456a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444811#discussion_r2366157311
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wavelib/package.nix b/pkgs/by-name/wa/wavelib/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "C Implementation of Discrete Wavelet Transform (DWT,SWT and MODWT)";
> +    homepage = "https://github.com/rafat/wavelib";
> +    license = licenses.bsd3;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ rowanG077 ];

`with` before attrsets (especially `with lib;`, _especially_ file-wide ones, _**especially**_ multiple ones) has been abused to death in the past and is now frowned upon. Just prepend `lib.` where necessary, it's just 4 chars
```suggestion
  meta = {
    description = "C Implementation of Discrete Wavelet Transform (DWT,SWT and MODWT)";
    homepage = "https://github.com/rafat/wavelib";
    license = lib.licenses.bsd3;
    platforms = lib.platforms.all;
    maintainers = with lib.maintainers; [ rowanG077 ];
```
