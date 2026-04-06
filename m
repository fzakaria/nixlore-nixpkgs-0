From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] android-studio: fix update script substituting incorrect URLs
Date: Mon, 06 Apr 2026 09:07:22 +0000
Message-ID: <507149.rc3038709435@nixpkgs.nixlore.dev>
In-Reply-To: <507149.patch.41dd676e8e7f@nixpkgs.nixlore.dev>
References: <507149@nixpkgs.nixlore.dev> <507149.patch.41dd676e8e7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507149#discussion_r3038709435
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/android-studio/update.sh b/pkgs/applications/editors/android-studio/update.sh
> @@ -40,15 +40,24 @@ updateChannel() {
> [...]
>      echo "updating $channel from $localVersion to $latestVersion"
>  
> -    local latestHash="$(nix-prefetch-url "https://dl.google.com/dl/android/studio/ide-zips/${latestVersion}/android-studio-${latestVersion}-linux.tar.gz")"
> -    local latestSri="$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$latestHash")"
> +    local latestUrl="$(getLatest "[.download[] | select(.link | endswith(\"-linux.tar.gz\"))][0].link" "$channel")"
> +    local latestHash="$(getLatest "[.download[] | select(.link | endswith(\"-linux.tar.gz\"))][0].checksum" "$channel")"
> +
> +    if [[ "$latestUrl" != https://edgedl.me.gvt1.com/android/studio/ide-zips/* ]]; then

Technically (AFAIK) this is coming from jetbrains' site so is "official." Do we want to know if it changes or not really?
