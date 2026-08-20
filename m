From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: fix 519484, but it will break when pandoc updates past 3.8
Date: Thu, 20 Aug 2026 18:40:52 +0000
Message-ID: <554473.rc3824372248@nixpkgs.nixlore.dev>
In-Reply-To: <554473@nixpkgs.nixlore.dev>
References: <554473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554473#discussion_r3824372248
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quarto/package.nix b/pkgs/by-name/qu/quarto/package.nix
> @@ -103,6 +103,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      --replace-fail 'kSyntaxHighlighting = "syntax-highlighting"' 'kSyntaxHighlighting = "highlight-style"' \
> +      --replace-fail '"--syntax-highlighting"' '"--highlight-style"'
> +    substituteInPlace $out/share/filters/modules/jog.lua \
> +      --replace-fail "elseif tp == 'pandoc TableHead' or tp == 'pandoc TableFoot' or" "elseif tp == 'pandoc TableBody' or tp == 'TableBody' then
> +          element.head = jogger(element.head)
> +          element.body = jogger(element.body)
> +        elseif tp == 'pandoc TableHead' or tp == 'pandoc TableFoot' or"
> +  '';

I have the feeling this should rather be a patch.

Also we can add conditions like:
```suggestion
  # This patches quarto to be compatible with pandoc <3.8
  # When pandoc updates, this fix will not be needed, and will probably break
  postFixup = lib.optionalString (lib.versions.versionOlder "3.8" pandoc)''
    substituteInPlace $out/bin/quarto.js \
      --replace-fail 'kSyntaxHighlighting = "syntax-highlighting"' 'kSyntaxHighlighting = "highlight-style"' \
      --replace-fail '"--syntax-highlighting"' '"--highlight-style"'
    substituteInPlace $out/share/filters/modules/jog.lua \
      --replace-fail "elseif tp == 'pandoc TableHead' or tp == 'pandoc TableFoot' or" "elseif tp == 'pandoc TableBody' or tp == 'TableBody' then
          element.head = jogger(element.head)
          element.body = jogger(element.body)
        elseif tp == 'pandoc TableHead' or tp == 'pandoc TableFoot' or"
  '';
```
