From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aw-watcher-media-player: init at 1.1.1
Date: Tue, 28 Oct 2025 21:05:17 +0000
Message-ID: <456584.rc2471034424@nixpkgs.nixlore.dev>
In-Reply-To: <456584.patch.de4cbac5939b@nixpkgs.nixlore.dev>
References: <456584@nixpkgs.nixlore.dev> <456584.patch.de4cbac5939b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456584#discussion_r2471034424
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aw-watcher-media-player/package.nix b/pkgs/by-name/aw/aw-watcher-media-player/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  postFixup = ''
> +    patchelf \
> +      --add-needed ${openssl.out}/lib/libssl.so.3 \
> +      --add-needed ${openssl.out}/lib/libcrypto.so.3 \
> +      --add-needed ${dbus.lib}/lib/libdbus-1.so.3 \
> +      $out/bin/$pname
> +  '';
> +

Manual patchelf usage in postFixup is fragile and likely unnecessary. rustPlatform.buildRustPackage automatically handles library linking when dependencies are properly declared in buildInputs. The hardcoded .so.3 version suffixes may break on library updates. Consider removing this postFixup hook and relying on the standard build process, or if linking issues persist, investigate the root cause in the upstream build configuration.
```suggestion

```
