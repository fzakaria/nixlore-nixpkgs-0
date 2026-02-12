From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbladerf: rename from libbladeRF, enable structuredAttrs & strictDeps
Date: Thu, 12 Feb 2026 09:41:42 +0000
Message-ID: <488485.rc2797817047@nixpkgs.nixlore.dev>
In-Reply-To: <488485.patch.8905042dd37b@nixpkgs.nixlore.dev>
References: <488485@nixpkgs.nixlore.dev> <488485.patch.8905042dd37b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488485#discussion_r2797817047
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -980,6 +967,7 @@ mapAliases {
>    libayatana-indicator-gtk3 = throw "'libayatana-indicator-gtk3' has been renamed to/replaced by 'libayatana-indicator'"; # Converted to throw 2025-10-27
>    libbaseencode = throw "'libbaseencode' has been removed because it was deprecated and archived upstream. Consider using 'libcotp' instead"; # Added 2026-01-15
>    libbencodetools = throw "'libbencodetools' has been renamed to/replaced by 'bencodetools'"; # Converted to throw 2025-10-27
> +  libbladeRF = warnAlias "'libbladeRF' has been renamed to 'libbladerf'" libbladerf; # Added 2026-02-08

Can we do a non-warning alias first? I run/test my config on stable + unstable, and when a warning like this hits unstable, it becomes unactionable, because the new name doesn't exist on the stable release.

If we add non-warning alias first, it can be quickly backported to stable, and then the warning can be applied to unstable.
