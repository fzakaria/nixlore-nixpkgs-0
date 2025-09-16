From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aic8800: init at 4.0+git20250410.b99ca8b6-2
Date: Tue, 16 Sep 2025 18:42:44 +0000
Message-ID: <443520.rc2353349298@nixpkgs.nixlore.dev>
In-Reply-To: <443520.patch.6e16b6370e7f@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev> <443520.patch.6e16b6370e7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520#discussion_r2353349298
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/aic8800/default.nix b/pkgs/os-specific/linux/aic8800/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/radxa-pkg/aic8800";
> +    description = "Aicsemi aic8800 Wi-Fi driver";
> +    license = with lib.licenses; [
> +      gpl3Only

This would be an unusual and problematic choice for a kernel module license, especially as it's clearly derived from GPL 2 code — e.g. src/SDIO/driver_fw/driver/aic8800/aic8800_fdrv/aic_br_ext.c still has a GPL 2 copyright notice.

I think we need clarity from upstream here.  Is the GPL 3 license a mistake?  As it stands it looks a lot like a violation of Realtek's (and probably other kernel developers') copyright.

cc @emilazy
