From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] karabiner-elements: fix notarization for drivers, karabiner-dk: init at 6.2.0, kanata: Fix darwin drivers based on karabiner-elements, haskellPackages.kmonad: add output for darwinDriver
Date: Wed, 08 Oct 2025 13:01:17 +0000
Message-ID: <445407.rc2413785584@nixpkgs.nixlore.dev>
In-Reply-To: <445407.patch.4a883e81805c@nixpkgs.nixlore.dev>
References: <445407@nixpkgs.nixlore.dev> <445407.patch.4a883e81805c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445407#discussion_r2413785584
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karabiner-dk/package.nix b/pkgs/by-name/ka/karabiner-dk/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  meta = {
> +    changelog = "https://github.com/pqrs-org/Karabiner-DriverKit-VirtualHIDDevice/releases/tag/${finalAttrs.src.tag}";
> +    description = "Virtual keyboard and virtual mouse using DriverKit on macOS";
> +    homepage = "https://karabiner-elements.pqrs.org/";
> +    maintainers = with lib.maintainers; [ auscyber ];
> +    license = lib.licenses.unlicense;
> +    platforms = lib.platforms.darwin;

```suggestion
    platforms = lib.platforms.darwin;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
```
Pre-compiled software must have a `sourceProvenance` flag set. See the [Nixpkgs Documentation](https://nixos.org/manual/nixpkgs/unstable/#sec-meta-sourceProvenance).
