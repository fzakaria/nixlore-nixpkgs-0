From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] various: fix update scripts
Date: Mon, 24 Nov 2025 19:33:42 +0000
Message-ID: <464656.rc2557498258@nixpkgs.nixlore.dev>
In-Reply-To: <464656.rc2557444234@nixpkgs.nixlore.dev>
References: <464656@nixpkgs.nixlore.dev> <464656.rc2557444234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464656#discussion_r2557498258
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/android-studio/update.sh b/pkgs/applications/editors/android-studio/update.sh
> @@ -61,7 +61,7 @@ else
>              beta|canary|stable)
>                  updateChannel "$1" ;;
>              *)
> -                echo "unknown channel: $1" && exit 1 ;;
> +                echo "unknown channel: $1" && exit 0 ;;

I'm actually not sure about this latest push FWIW, maybe @JohnRTitor knows better. It doesn't seem like the update script was able to find the dev release but found everything else, which was the actual problem (and was hidden by what @adrian-gierakowski mentioned)
