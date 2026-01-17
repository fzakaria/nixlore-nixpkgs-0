From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plezy: init at 1.14.1
Date: Sat, 17 Jan 2026 23:34:20 +0000
Message-ID: <480884.rc2701828465@nixpkgs.nixlore.dev>
In-Reply-To: <480884.patch.77a1e2962e7c@nixpkgs.nixlore.dev>
References: <480884@nixpkgs.nixlore.dev> <480884.patch.77a1e2962e7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480884#discussion_r2701828465
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plezy/package.nix b/pkgs/by-name/pl/plezy/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +  imagemagick,
> +}:
> +
> +let
> +  libwebrtc = fetchzip {
> +    url = "https://github.com/flutter-webrtc/flutter-webrtc/releases/download/v1.2.1/libwebrtc.zip";
> +    hash = "sha256-i4LRG44f//SDIOl072yZavkYoTZdiydPZndeOm6/fBM=";
> +  };

Maybe this could be extracted to a separate package and built? `fluffychat` also seems to be using it:
https://github.com/NixOS/nixpkgs/blob/3a6d81abe1decfd10448d78af7611ec45aa4a9bb/pkgs/by-name/fl/fluffychat/package.nix#L28-L31

Normally I'd also say that the package should have `meta.sourceProvenance` set  since it's fetching binary blobs, but `fluffychat` also fetches this and doesn't set it...
