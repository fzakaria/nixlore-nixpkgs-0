From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riptide: init at 0.6.0
Date: Wed, 21 Oct 2026 19:31:17 +0000
Message-ID: <576938.rc4341080004@nixpkgs.nixlore.dev>
In-Reply-To: <576938@nixpkgs.nixlore.dev>
References: <576938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576938#discussion_r4341080004
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/riptide/package.nix b/pkgs/by-name/ri/riptide/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +  cefSha1 = "9794ecf85ccd4dfcca42bfaac7a7666004f051e8";
> +  cef =
> +    (cef-binary.override {
> +      version = cefVersion;
> +      gitRevision = cefGitRevision;
> +      chromiumVersion = cefChromiumVersion;
> +      srcHashes.x86_64-linux = "sha256-zYnjZgVdRBKUL6JTNKn8mKW2n/Wwq/YgnJTi2eOABaI=";
> +    }).overrideAttrs

I am always suspicious of adding new chromium builds to nixpkgs as they are a security burden. 
https://nvd.nist.gov/vuln/search?cpeFilterMode=cpe&cpeName=cpe:2.3:a:google:chrome:154.0.8037.94:*:*:*:*:*:*:*&resultType=records

Will you upgrade the chromium binary without the package (in this case, riptide) having an upgrade?
