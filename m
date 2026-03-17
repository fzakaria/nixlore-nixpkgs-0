From: "Cloudef" <Cloudef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Partially fix cross compilation for Zig
Date: Tue, 17 Mar 2026 02:28:09 +0000
Message-ID: <438621.rc2944009550@nixpkgs.nixlore.dev>
In-Reply-To: <438621.rc2528565984@nixpkgs.nixlore.dev>
References: <438621@nixpkgs.nixlore.dev> <438621.rc2528565984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438621#discussion_r2944009550
X-GitHub-Login: Cloudef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -370,6 +370,22 @@ let
>          # Handle Android SDK and NDK versions.
>          androidSdkVersion = args.androidSdkVersion or null;
>          androidNdkVersion = args.androidNdkVersion or null;
> +
> +        zigTarget =
> +          let
> +            cpu = final.parsed.cpu.name;

I wrote this small tool in zig2nix for target translation <https://github.com/Cloudef/zig2nix/blob/master/src/zig2nix/src/Target.zig>. nixpkgs probably should use some sort of generated table.
