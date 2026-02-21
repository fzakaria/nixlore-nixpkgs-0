From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: refactor substituters options
Date: Sat, 21 Feb 2026 11:46:01 +0000
Message-ID: <492722.rc2836115215@nixpkgs.nixlore.dev>
In-Reply-To: <492722.rc2836087591@nixpkgs.nixlore.dev>
References: <492722@nixpkgs.nixlore.dev> <492722.rc2836087591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492722#discussion_r2836115215
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
> @@ -141,17 +141,16 @@ in
>      substituters = {
>        urls = lib.mkOption {
>          type = with lib.types; listOf str;
> -        default = [
> +        default = [ ];
> +        defaultText = [

i knew `example` could take any serializeable values, like in https://github.com/NixOS/nixpkgs/blob/0182a361324364ae3f436a63005877674cf45efb/nixos/modules/system/boot/networkd.nix#L2175-L2181

but turns out `defaultText` can too:
https://github.com/user-attachments/assets/42e68adb-fb6b-48b0-ac3a-885df3250440
