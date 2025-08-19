From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskchampion-sync-server: 0.6.1 -> 0.7.0
Date: Tue, 19 Aug 2025 20:23:52 +0000
Message-ID: <429912.rc2286249063@nixpkgs.nixlore.dev>
In-Reply-To: <429912.patch.f95f31ff2dfd@nixpkgs.nixlore.dev>
References: <429912@nixpkgs.nixlore.dev> <429912.patch.f95f31ff2dfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429912#discussion_r2286249063
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taskchampion-sync-server/package.nix b/pkgs/by-name/ta/taskchampion-sync-server/package.nix
> @@ -1,19 +1,32 @@
> [...]
> +
> +  preBuild = ''
> +    export OPENSSL_DIR=${lib.getDev openssl}
> +    export OPENSSL_LIB_DIR=${lib.getLib openssl}/lib
> +  '';
> +
> +  # Use system openssl.
> +  OPENSSL_NO_VENDOR = 1;

```suggestion
  env.OPENSSL_NO_VENDOR = 1;
```
