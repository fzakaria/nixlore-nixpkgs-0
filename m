From: "Pignated" <Pignated@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ufbt: init at 0.2.6
Date: Wed, 01 Apr 2026 19:24:48 +0000
Message-ID: <498413.rc3024168595@nixpkgs.nixlore.dev>
In-Reply-To: <498413.rc2943479114@nixpkgs.nixlore.dev>
References: <498413@nixpkgs.nixlore.dev> <498413.rc2943479114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498413#discussion_r3024168595
X-GitHub-Login: Pignated
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uf/ufbt/package.nix b/pkgs/by-name/uf/ufbt/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    nativeBuildInputs = [ autoPatchelfHook ];
> +    buildInputs = [
> +      stdenv.cc.cc.lib
> +      ncurses5
> +      python3
> +      libxcrypt-legacy
> +    ];
> +  };

Using that will fail to build. For reasons beyond me, ufbt only works with two specific versions of the toolchain, gcc-arm-embedded-13.2 being one of them. I would've much rather used that
