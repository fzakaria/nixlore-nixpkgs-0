From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox, thunderbird: enable LTO on Darwin
Date: Wed, 14 Jan 2026 00:11:39 +0000
Message-ID: <457369.rc2688511008@nixpkgs.nixlore.dev>
In-Reply-To: <457369@nixpkgs.nixlore.dev>
References: <457369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457369#discussion_r2688511008
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox.nix
> @@ -7,34 +7,39 @@
> [...]
> +      maxSilent = 14400; # 4h, double the default of 7200s (c.f. #129212, #129115)
> +      license = lib.licenses.mpl20;
> +      mainProgram = "firefox";
> +    };
> +    tests = {
> +      inherit (nixosTests) firefox;
> +      ltoDisabled = self.override { ltoSupport = false; };
> +      ltoEnabled = self.override { ltoSupport = true; };

Means we are building twice for testing purposes? Why?
