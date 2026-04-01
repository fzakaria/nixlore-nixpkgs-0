From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Wed, 01 Apr 2026 06:31:58 +0000
Message-ID: <497465.rc3020072747@nixpkgs.nixlore.dev>
In-Reply-To: <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3020072747
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,251 @@
> [...]
> +        local packageJson="$1"
> +        local currentVersion="$(sed -n 's/.*"version": "\([^"]*\)".*/\1/p' "$packageJson" | head -n1)"
> +        local currentVersionPattern replacementVersionPattern
> +
> +        test -n "$currentVersion"
> +
> +        currentVersionPattern='"version": "'"$currentVersion"'"'
> +        replacementVersionPattern='"version": "${finalAttrs.version}"'

```suggestion
        replacementVersionPattern='"version": ${finalAttrs.version}'
```

No need to quote this part, it will always be expanded since it's a Nix expression.
