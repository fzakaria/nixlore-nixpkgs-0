From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hp-unified-linux-driver: init at 1.00.39.12_00.15
Date: Sun, 07 Dec 2025 10:03:00 +0000
Message-ID: <468537.rc2596204840@nixpkgs.nixlore.dev>
In-Reply-To: <468537.patch.9ad97e2943f6@nixpkgs.nixlore.dev>
References: <468537@nixpkgs.nixlore.dev> <468537.patch.9ad97e2943f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468537#discussion_r2596204840
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hp-unified-linux-driver/package.nix b/pkgs/by-name/hp/hp-unified-linux-driver/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +  fetchurl,
> +  patchPpdFilesHook,
> +  patchelfUnstable,
> +}:
> +
> +let
> +  version = "1.00.39.12_00.15";
> +  installationPath = if stdenv.hostPlatform.system == "x86_64-linux" then "x86_64" else "i386";

Maybe it's easy to also cover `aarch64-linux` here, as the (binary) source archive also contains a directory `aarch64` containing files with the same names as in `x86_64`.  I suggest to use an attrset here maping host platforms to directory names (to provoke an error when an unsupported platform is picked).
