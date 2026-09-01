From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotonoha: init at 0.2.1
Date: Tue, 01 Sep 2026 09:41:46 +0000
Message-ID: <558686.rc3902832190@nixpkgs.nixlore.dev>
In-Reply-To: <558686.patch.aeb181732594@nixpkgs.nixlore.dev>
References: <558686@nixpkgs.nixlore.dev> <558686.patch.aeb181732594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558686#discussion_r3902832190
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotonoha/package.nix b/pkgs/by-name/ko/kotonoha/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    install -Dm644 packaging/kotonoha.1 \
> +      "$out/share/man/man1/kotonoha.1"
> +  '';
> +
> +  # Python's wrapper is a shell script, so wrapQtAppsHook does not detect it.
> +  dontWrapQtApps = true;
> +  postFixup = ''
> +    wrapQtApp "$out/bin/kotonoha"

It seems that we're doing [double wrapping](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#wrapprogram-executable-makewrapperargs-fun-wrapprogram) here, which should generally be avoided. Maybe something like this could work?

```nix
  preFixup = ''
    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
  '';
```
