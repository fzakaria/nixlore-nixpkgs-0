From: "yuzeguitarist" <yuzeguitarist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deck-app: init at 1.4.5
Date: Sun, 12 Apr 2026 13:17:32 +0000
Message-ID: <505988.rc3069508310@nixpkgs.nixlore.dev>
In-Reply-To: <505988.patch.52af425964c6@nixpkgs.nixlore.dev>
References: <505988@nixpkgs.nixlore.dev> <505988.patch.52af425964c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505988#discussion_r3069508310
X-GitHub-Login: yuzeguitarist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deck-app/package.nix b/pkgs/by-name/de/deck-app/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Deck is a modern, native, privacy-first clipboard manager for macOS.";
> +    homepage = "https://deckclip.app/";
> +    changelog = "https://github.com/yuzeguitarist/Deck/releases/tag/v${finalAttrs.version}";
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    platforms = [ "aarch64-darwin" ];

Really appreciate you taking the time to package this for nixpkgs!

One small thing: Deck ships as a Universal Binary and supports both Apple Silicon and Intel Macs, so it might be worth updating line 43 to include `x86_64-darwin` as well:

```nix
platforms = [ "aarch64-darwin" "x86_64-darwin" ];
```
