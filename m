From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] avahi: Handle 5 security findings + 1 NixOS mitigation
Date: Sat, 11 Apr 2026 02:38:15 +0000
Message-ID: <508012.rc3067445969@nixpkgs.nixlore.dev>
In-Reply-To: <508012.patch.a466737f299c@nixpkgs.nixlore.dev>
References: <508012@nixpkgs.nixlore.dev> <508012.patch.a466737f299c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508012#discussion_r3067445969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -155,8 +155,12 @@ in
> [...]
>        type = lib.types.bool;
> -      default = true;
> -      description = "Whether to enable wide-area service discovery.";
> +      default = false;
> +      description = ''
> +        Whether to enable wide-area service discovery.
> +
> +        This is currently disabled by default as a mitigation for `CVE-2024-52615`/`GHSA-x6vp-f33h-h32g`.

```suggestion
        It is recommended to keep this options disabled as it exposes the system to `CVE-2024-52615`/`GHSA-x6vp-f33h-h32g`.
```
