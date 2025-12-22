From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grammalecte: update src.url
Date: Mon, 22 Dec 2025 18:21:10 +0000
Message-ID: <473326.rc2640812704@nixpkgs.nixlore.dev>
In-Reply-To: <473326.rc2640807445@nixpkgs.nixlore.dev>
References: <473326@nixpkgs.nixlore.dev> <473326.rc2640807445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473326#discussion_r2640812704
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -191,6 +191,7 @@ mapAliases {
>    gplaycli = throw "'gplaycli' has been removed as it was broken and lacked maintenance"; # Added 2025-11-09
>    gpy = throw "'gpy' has been removed as it is based on 'paramz', which was removed"; # added 2025-11-10
>    gradient_statsd = throw "'gradient_statsd' has been renamed to/replaced by 'gradient-statsd'"; # Converted to throw 2025-10-29
> +  grammalecte = throw "'grammalecte' ssl certs expired"; # Added 2025-12-22

```
trying https://grammalecte.net/grammalecte/zip/Grammalecte-fr-v2.1.1.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
```

the root website works, but they do not have ssl certs for their git repo properly configured. I was able to get this to work with http, but that is not secure.

To repro yourself, you can run:

```
nix-build --expr 'with $A_LOCAL_NIXPKGS_CHECKOUT {config.allowUnfree = true;}; python3Packages.grammalecte.src' --substituters ""
````
