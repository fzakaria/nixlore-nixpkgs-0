From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeScriptWriter: use structuredAttrs instead of passAsFile, enable strictDeps
Date: Wed, 10 Jun 2026 14:29:58 +0000
Message-ID: <498938.rc3389149559@nixpkgs.nixlore.dev>
In-Reply-To: <498938.patch.74280b00c828@nixpkgs.nixlore.dev>
References: <498938@nixpkgs.nixlore.dev> <498938.patch.74280b00c828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498938#discussion_r3389149559
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
> @@ -153,18 +141,27 @@ rec {
>              fi
>  
>              echo "#! $interpreterLine" > $out
> -            cat "$contentPath" >> $out
> +            ${
> +              if types.str.check content then ''printf "%s" "$content" >> $out'' else ''cat "$content" >> $out''

Q: why do this in nix instead of bash?

```bash
if [ -f "$content"]; then
  cat "$content" >> "$out"
else
  printf %s "$content" >> "$out"
fi
```

Although, I feel like it may be more robust (and avoid confusing names) if we kept the separate `content` and `contentPath` attributes, like before.

```sh
if [ -n "''${contentPath-}" ] && [ -f "$contentPath" ]; then
  cat "$contentPath" >> "$out"
else
  printf %s "$content" >> "$out"
fi
```

?
