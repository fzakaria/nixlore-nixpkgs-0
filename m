From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noise-repellent: 0.2.0 -> 0.3.2
Date: Sun, 16 Aug 2026 10:07:27 +0000
Message-ID: <553138.rc3791491751@nixpkgs.nixlore.dev>
In-Reply-To: <553138.rc3790731350@nixpkgs.nixlore.dev>
References: <553138@nixpkgs.nixlore.dev> <553138.rc3790731350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553138#discussion_r3791491751
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libspecbleach/package.nix b/pkgs/by-name/li/libspecbleach/package.nix
> @@ -2,36 +2,39 @@
> [...]
> -  buildInputs = [
> -    fftwFloat
> +
> +  buildInputs = [ fftwFloat ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "USE_SYSTEM_FFTW" true)
> +    (lib.cmakeBool "ENABLE_TESTS" false)

Good catch, they do.
