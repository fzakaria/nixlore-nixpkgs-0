From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: add options to accept empty segments in suffix and prefix
Date: Sun, 11 Oct 2026 15:52:23 +0000
Message-ID: <572812.rc4242191579@nixpkgs.nixlore.dev>
In-Reply-To: <572812.rc4242186503@nixpkgs.nixlore.dev>
References: <572812@nixpkgs.nixlore.dev> <572812.rc4242186503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572812#discussion_r4242191579
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh b/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
> @@ -134,8 +139,9 @@ makeCWrapper() {
>                  n=$((n + 3))
>                  [ $n -ge "$length" ] && main="$main#error makeCWrapper: $p takes 3 arguments"$'\n'
>              ;;
> -            --suffix)
> +            --suffix|--suffix-unchecked)
>                  cmd=$(setEnvSuffix "${params[n + 1]}" "${params[n + 2]}" "${params[n + 3]}")
> +                [ "$p" = --suffix-unchecked ] || cmd+=$(assertNoEmptySegment "$p" "${params[n + 1]}" "${params[n + 2]}" "${params[n + 3]}")

oh... gosh... wait does this generate C? 😂  ok I see. wow. amazed and horrified.
