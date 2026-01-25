From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patch-shebangs: optimize bash and add ANSI C implementation
Date: Sun, 25 Jan 2026 22:34:46 +0000
Message-ID: <482713.rc2725983535@nixpkgs.nixlore.dev>
In-Reply-To: <482713.patch.36971366b138@nixpkgs.nixlore.dev>
References: <482713@nixpkgs.nixlore.dev> <482713.patch.36971366b138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482713#discussion_r2725983535
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -120,37 +126,32 @@ patchShebangs() {
> [...]
> +                touch -r "$tmpFile" "$f"
> +
> +                if [[ -n "$restoreReadOnly" ]]; then
>                      chmod -w "$f"
>                  fi
>  
> -                touch --date "$timestamp" "$f"
> +                patchedFiles+=("$f: interpreter directive changed from \"$oldInterpreterLine\" to \"$newInterpreterLine\"")

i'd worry that buffering status messages like this would make `patchShebangs` (and its users) less debuggable.
