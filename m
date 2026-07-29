From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resterm: 0.46.4 -> 0.48.1
Date: Wed, 29 Jul 2026 13:41:22 +0000
Message-ID: <546470.rc3674802784@nixpkgs.nixlore.dev>
In-Reply-To: <546470.patch.103602e78c73@nixpkgs.nixlore.dev>
References: <546470@nixpkgs.nixlore.dev> <546470.patch.103602e78c73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546470#discussion_r3674802784
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resterm/package.nix b/pkgs/by-name/re/resterm/package.nix
> @@ -27,6 +27,12 @@ buildGoModule (finalAttrs: {
>  
>    subPackages = [ "cmd/resterm" ];
>  
> +  # Skip tests that require network access or socket binding
> +  checkFlags = [
> +    "-skip"
> +    "^(TestServeMocksStartsAndStopsWithContext|TestServeMocksRequiresTLSPair|TestServeMocksValidatesJournalLimitsAsUsageErrors|TestMockControlCommandsResetClearAndVerify|TestCLIUpdaterCheckDev)$"

Not blocking, but can we rephase it to avoid long lines?

`concatStringsSep "|" [ "TestServeMocksStartsAndStopsWithContext" ... ]`
