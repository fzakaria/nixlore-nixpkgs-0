From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eventsourcingdb: init at 1.2.0
Date: Thu, 05 Feb 2026 01:19:17 +0000
Message-ID: <473262.rc2766642225@nixpkgs.nixlore.dev>
In-Reply-To: <473262.patch.f0a9b1032707@nixpkgs.nixlore.dev>
References: <473262@nixpkgs.nixlore.dev> <473262.patch.f0a9b1032707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473262#discussion_r2766642225
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/eventsourcingdb/package.nix b/pkgs/by-name/ev/eventsourcingdb/package.nix
> @@ -0,0 +1,55 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchurl,
> +  autoPatchelfHook,
> +}:
> +

```suggestion
let 
    version = "1.2.0";
    srcs = {
      x86_64-linux = fetchurl {
        url = "https://eventsourcingdb.s3.fr-par.scw.cloud/${version}/eventsourcingdb-linux-amd64";
        hash = "sha256-FDr6mn1JiRG9jZNz+z+hAAyucM5AV1rmDuEZy5jZ82U=";
      };

     aarch64-linux = fetchurl {
        url = "https://eventsourcingdb.s3.fr-par.scw.cloud/${version}/eventsourcingdb-linux-arm64";
        hash = "sha256-/ObI789jqkP4wnPIfq7TuRO/1DZmQdmzfH9AL8XA2C4=";
     };
   };
in 
```

Nit.
