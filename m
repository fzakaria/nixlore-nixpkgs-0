From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wavelib: init at 0-unstable-2025-12-12
Date: Sun, 21 Sep 2025 09:50:32 +0000
Message-ID: <444811.rc2366153100@nixpkgs.nixlore.dev>
In-Reply-To: <444811.patch.7ac2830456a3@nixpkgs.nixlore.dev>
References: <444811@nixpkgs.nixlore.dev> <444811.patch.7ac2830456a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444811#discussion_r2366153100
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wavelib/package.nix b/pkgs/by-name/wa/wavelib/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  doCheck = true;
> +  checkPhase = ''
> +    Bin/Release/wavelibLibTests
> +  '';

is this a compiled executable? if so, make sure that the build platform can execute binaries for host platform (so that it won't break cross-building and will just be skipped):
```suggestion
  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
  checkPhase = ''
    runHook preCheck
    Bin/Release/wavelibLibTests
    runHook postCheck
  '';
```
example: https://github.com/NixOS/nixpkgs/blob/a1f79a1770d05af18111fbbe2a3ab2c42c0f6cd0/pkgs/by-name/re/recordbox/package.nix#L85

also pre- and post- hooks are necessary to keep in phases
