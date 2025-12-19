From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: init at 3.7.5
Date: Fri, 19 Dec 2025 18:15:06 +0000
Message-ID: <470084.rc2635901873@nixpkgs.nixlore.dev>
In-Reply-To: <470084.patch.91aa5543661e@nixpkgs.nixlore.dev>
References: <470084@nixpkgs.nixlore.dev> <470084.patch.91aa5543661e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470084#discussion_r2635901873
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-shell/package.nix b/pkgs/by-name/no/noctalia-shell/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    rm -R $out/share/noctalia-shell/Bin/dev
> +  '';
> +
> +  preFixup = ''
> +    qtWrapperArgs+=(
> +      --prefix PATH : ${lib.makeBinPath runtimeDeps}
> +      --add-flags "-p $out/share/noctalia-shell"
> +      ${if giTypelibPath != null then "--prefix GI_TYPELIB_PATH : ${giTypelibPath}" else ""}

```suggestion
      ${lib.optionalString calendarSupport "--prefix GI_TYPELIB_PATH : ${giTypelibPath}"}
```
