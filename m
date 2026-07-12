From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cs2-chat-translator: init at 0.1.0
Date: Sun, 12 Jul 2026 12:38:48 +0000
Message-ID: <499663.rc3566309953@nixpkgs.nixlore.dev>
In-Reply-To: <499663.patch.73f99763c9e7@nixpkgs.nixlore.dev>
References: <499663@nixpkgs.nixlore.dev> <499663.patch.73f99763c9e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499663#discussion_r3566309953
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/cs2-chat-translator/package.nix b/pkgs/by-name/cs/cs2-chat-translator/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    rev = "main";
> +    sha256 = "sha256-KgWLpuUe4vyTNS89NnN2GtQsyGraCMuKgv91zNPdVoQ=";
> +  };
> +
> +  npmDepsHash = "sha256-P4NEXFda+U1V6NXL9dv2H0uEcwbV8jKgpWorP8vRB68=";
> +
> +  nodejs = nodejs_20;
> +  buildInputs = [ xdotool ];

I don't think the tool looks for xdotool at build time. You need to make a wrapper for the binary instead (grep for `lib.makeBinPath`).
