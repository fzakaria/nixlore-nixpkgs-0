From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-vpn: 4.16.5 -> 4.18.5
Date: Sat, 03 Oct 2026 16:11:03 +0000
Message-ID: <569789.rc4173868420@nixpkgs.nixlore.dev>
In-Reply-To: <569789.patch.4b34f39907aa@nixpkgs.nixlore.dev>
References: <569789@nixpkgs.nixlore.dev> <569789.patch.4b34f39907aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569789#discussion_r4173868420
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-vpn/linux.nix b/pkgs/by-name/pr/proton-vpn/linux.nix
> @@ -83,10 +89,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
>    disabledTestPaths = [
> +    # Segmentation fault while creating GTK demo screens in a headless build
> +    "tests/unit/demo"
>      # Segmentation fault during widgets tests
>      "tests/unit/widgets"
>      # Segmentation fault during GObject signal test
>      "tests/unit/utils/test_safe_signal_connect.py"
> +    # Upstream controller tests still assert the retired FreeRescope gating.

Is upstream aware of this? If not could you open an issue and/or PR?
