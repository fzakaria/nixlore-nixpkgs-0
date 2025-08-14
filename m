From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudflare-ddns: init at 2.0
Date: Thu, 14 Aug 2025 02:01:45 +0000
Message-ID: <433367.rc2275117803@nixpkgs.nixlore.dev>
In-Reply-To: <433367.patch.5b42f3cb95bb@nixpkgs.nixlore.dev>
References: <433367@nixpkgs.nixlore.dev> <433367.patch.5b42f3cb95bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433367#discussion_r2275117803
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudflare-ddns/package.nix b/pkgs/by-name/cl/cloudflare-ddns/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +      Telegram notifications, CSV logging, and hook commands.
> +    '';
> +    homepage = "https://github.com/fernvenue/cloudflare-ddns";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ bdim404 ];
> +    platforms = platforms.unix;
> +    mainProgram = "cloudflare-ddns";
> +  };

```suggestion
  meta = {
    description = "Lightweight Cloudflare DDNS script";
    longDescription = ''
      A lightweight script for updating Cloudflare DNS records automatically.
      Supports IPv4 and IPv6, multiple records, smart monitoring, automatic caching,
      multiple authentication methods, proxy support, systemd integration,
      Telegram notifications, CSV logging, and hook commands.
    '';
    homepage = "https://github.com/fernvenue/cloudflare-ddns";
    license = lib.licenses.bsd3;
    maintainers = with lib.maintainers; [ bdim404 ];
    platforms = lib.platforms.unix;
    mainProgram = "cloudflare-ddns";
  };
```

Don't use `with lib;`
