From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jack-client: init at 0.5.5
Date: Wed, 24 Jun 2026 20:47:50 +0000
Message-ID: <533115.rc3470191547@nixpkgs.nixlore.dev>
In-Reply-To: <533115.rc3465857339@nixpkgs.nixlore.dev>
References: <533115@nixpkgs.nixlore.dev> <533115.rc3465857339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533115#discussion_r3470191547
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jack-client/default.nix b/pkgs/development/python-modules/jack-client/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +  LIBJACK2 = "${lib.getLib libjack2}/lib/libjack${stdenv.hostPlatform.extensions.sharedLibrary}";
> +
> +  postPatch = ''
> +    substituteInPlace src/jack.py \
> +      --replace-fail "_find_library('libjack64')" "'$LIBJACK2'" \
> +      --replace-fail "_find_library('libjack')" "'$LIBJACK2'" \
> +      --replace-fail "_find_library('jack')" "'$LIBJACK2'"
> +  '';

This causes an infinite recursion due to `libjack2 = "${lib.getLib libjack2}...`.
