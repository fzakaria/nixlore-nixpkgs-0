From: "rub-br" <rub-br@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: build driver with kernelModuleMakeFlags
Date: Fri, 30 Oct 2026 09:30:44 +0000
Message-ID: <580470.rc4422226457@nixpkgs.nixlore.dev>
In-Reply-To: <580470.rc4414188323@nixpkgs.nixlore.dev>
References: <580470@nixpkgs.nixlore.dev> <580470.rc4414188323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580470#discussion_r4422226457
X-GitHub-Login: rub-br
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sysdig/default.nix b/pkgs/os-specific/linux/sysdig/default.nix
> @@ -165,13 +166,16 @@ stdenv.mkDerivation {
>        kernel_dev=${kernel.dev}
>        kernel_dev=''${kernel_dev#${builtins.storeDir}/}
>        kernel_dev=''${kernel_dev%%-linux*dev*}
> +      # sign after patching; aggregateModules needs scap.ko.cer
>        if test -f "$out/lib/modules/${kernel.modDirVersion}/extra/scap.ko"; then
>            sed -i "s#$kernel_dev#................................#g" $out/lib/modules/${kernel.modDirVersion}/extra/scap.ko
> +          ${lib.getExe buildPackages.kmodigest} $out/lib/modules/${kernel.modDirVersion}/extra/scap.ko

Passed in `kernelModuleMakeFlags` as @emilazy suggested
