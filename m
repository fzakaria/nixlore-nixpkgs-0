From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy: add nginx support
Date: Thu, 30 Apr 2026 07:57:21 +0000
Message-ID: <490234.rc3166442025@nixpkgs.nixlore.dev>
In-Reply-To: <490234.rc3120189047@nixpkgs.nixlore.dev>
References: <490234@nixpkgs.nixlore.dev> <490234.rc3120189047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490234#discussion_r3166442025
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
> @@ -88,7 +103,7 @@ in
>  
>        services.ntfy-sh.settings = {
>          auth-file = lib.mkDefault "/var/lib/ntfy-sh/user.db";
> -        listen-http = lib.mkDefault "127.0.0.1:2586";
> +        listen-http = lib.mkDefault defaultListen;

Was there a reason for avoiding `lib.mkIf` here? This line actually causes nixosTests.ntfy-sh to fail due to infinite recursion. (Not sure why neither CI nor nixpkgs-review caught this? I thought at least the latter would run this test automatically)
