From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wavelib: init at 0-unstable-2025-12-12
Date: Sun, 21 Sep 2025 10:04:02 +0000
Message-ID: <444811.rc2366157551@nixpkgs.nixlore.dev>
In-Reply-To: <444811.patch.7ac2830456a3@nixpkgs.nixlore.dev>
References: <444811@nixpkgs.nixlore.dev> <444811.patch.7ac2830456a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444811#discussion_r2366157551
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wavelib/package.nix b/pkgs/by-name/wa/wavelib/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  doCheck = true;
> +  checkPhase = ''
> +    Bin/Release/wavelibLibTests
> +  '';
> +
> +  # Don't install the test binary
> +  postInstall = ''
> +    rm -f $out/bin/wavelibLibTests

```suggestion
    rm -r $out/bin
```
it's the only executable there, so removing it results in an empty `$out/bin` (which stdenv doesn't clean up)
