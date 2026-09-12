From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mojo-bin: init at 1.0.0
Date: Sat, 12 Sep 2026 14:24:17 +0000
Message-ID: <559250.rc3996480108@nixpkgs.nixlore.dev>
In-Reply-To: <559250.patch.4901f45984cc@nixpkgs.nixlore.dev>
References: <559250@nixpkgs.nixlore.dev> <559250.patch.4901f45984cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559250#discussion_r3996480108
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mojo-bin/update.sh b/pkgs/by-name/mo/mojo-bin/update.sh
> @@ -0,0 +1,93 @@
> [...]
> +    --argjson mojoLldbLibs "$mojoLldbLibs" \
> +    '{ $maxCore, $mojo, $mojoCompiler, $mojoLldbLibs }')
> +
> +  if [[ $system == x86_64-linux ]]; then
> +    x86_64Linux=$systemJson
> +  else
> +    aarch64Linux=$systemJson
> +  fi

Use case instead of if now that we have three systems.

```suggestion
  case "$system" in
    x86_64-linux)
      x86_64Linux=$systemJson
      ;;
    aarch64-linux)
      aarch64Linux=$systemJson
      ;;
    aarch64-darwin)
      aarch64Darwin=$systemJson
      ;;
  esac
```
