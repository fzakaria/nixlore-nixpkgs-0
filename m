From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] traccar: 6.15.2 -> 6.15.3
Date: Wed, 01 Jul 2026 15:19:21 +0000
Message-ID: <516776.rc3507100841@nixpkgs.nixlore.dev>
In-Reply-To: <516776.rc3504765815@nixpkgs.nixlore.dev>
References: <516776@nixpkgs.nixlore.dev> <516776.rc3504765815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516776#discussion_r3507100841
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/traccar/package.nix b/pkgs/by-name/tr/traccar/package.nix
> @@ -1,43 +1,100 @@
> [...]
>    '';
>  
>    meta = {
>      description = "Open source GPS tracking system";
>      homepage = "https://www.traccar.org/";
> -    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
> +    sourceProvenance = with lib.sourceTypes; [
> +      binaryBytecode

Yes, the Java dependencies are being downloaded by Maven instead of being built from source. So only Traccar is built from source (see `$out/lib`).
