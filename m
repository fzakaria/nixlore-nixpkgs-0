From: "Kritnich" <Kritnich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scanservjs: package the backend with the frontend
Date: Mon, 23 Feb 2026 13:56:12 +0000
Message-ID: <492318.rc2840998063@nixpkgs.nixlore.dev>
In-Reply-To: <492318.patch.ce48d7f109ab@nixpkgs.nixlore.dev>
References: <492318@nixpkgs.nixlore.dev> <492318.patch.ce48d7f109ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492318#discussion_r2840998063
X-GitHub-Login: Kritnich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/scanservjs.nix b/nixos/modules/services/hardware/scanservjs.nix
> @@ -71,15 +71,23 @@ in
> [...]
> +            default = "127.0.0.1";
> +          };
> +          port = lib.mkOption {
> +            type = lib.types.port;
> +            description = "The port to listen on.";
> +            default = 8080;
> +          };
> +          previewDirectory = lib.mkOption {

The package itself is in the nix store, which is read only and makes scanservjs not work because it can not put preview files there. Why add this option in the first place? By default, it puts the preview files under the state directory, which is fine, no? I suggest just removing the option `previewDirectory` unless there is a reason for it existing.
