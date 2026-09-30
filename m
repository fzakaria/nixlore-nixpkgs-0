From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang-language-platform: 2026-01-15 -> 2026-08-10
Date: Wed, 30 Sep 2026 14:10:56 +0000
Message-ID: <568661.rc4145520259@nixpkgs.nixlore.dev>
In-Reply-To: <568661.r5367359049@nixpkgs.nixlore.dev>
References: <568661@nixpkgs.nixlore.dev> <568661.r5367359049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568661#discussion_r4145520259
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/erlang-language-platform/update.sh b/pkgs/by-name/er/erlang-language-platform/update.sh
> @@ -12,8 +12,6 @@ release_json=$(curl_github https://api.github.com/repos/WhatsApp/erlang-language
>  version=$(echo "$release_json" | jq -r '.tag_name')
>  releases=$(echo "$release_json" | jq -r '.assets[] | select(.browser_download_url | test(".tar.gz$")) | .name + ":" + .browser_download_url')
>  
> -update-source-version erlang-language-platform "$version" --file=./pkgs/by-name/er/erlang-language-platform/package.nix

This definitely breaks because of the unique way versioning/hashing is handled in this package, but removing it from the update script also makes the update script incomplete.  The maintainers are going to have to decide how to deal with this.
