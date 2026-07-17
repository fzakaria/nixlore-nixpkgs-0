From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnspec: 13.28.0 -> 13.29.2
Date: Fri, 17 Jul 2026 08:38:39 +0000
Message-ID: <542552.rc3601660436@nixpkgs.nixlore.dev>
In-Reply-To: <542552.patch.10be5f95860d@nixpkgs.nixlore.dev>
References: <542552@nixpkgs.nixlore.dev> <542552.patch.10be5f95860d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542552#discussion_r3601660436
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cn/cnspec/package.nix b/pkgs/by-name/cn/cnspec/package.nix
> @@ -6,25 +6,25 @@
> [...]
> +  vendorHash = "sha256-c1EvqdU7xNnihRzX+BhGC2Q644qZOwsu1FKa4KNJbHU=";
>  
>    subPackages = [ "apps/cnspec" ];
>  
>    ldflags = [
>      "-s"
>      "-w"
> -    "-X=go.mondoo.com/cnspec.Version=${finalAttrs.version}"

Would probably help in the future

`    "-X=go.mondoo.com/cnspec/v${(lib.versions.major finalAttrs.version)}.Version=${finalAttrs.version}"
`
