From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipse: 1.1.0 -> 1.2.1
Date: Sun, 01 Mar 2026 04:40:41 +0000
Message-ID: <484504.rc2868414971@nixpkgs.nixlore.dev>
In-Reply-To: <484504@nixpkgs.nixlore.dev>
References: <484504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484504#discussion_r2868414971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clipse/package.nix b/pkgs/by-name/cl/clipse/package.nix
> @@ -2,26 +2,59 @@
> [...]
> +    };
> +
> +    vendorHash = "sha256-rq+2UhT/kAcYMdla+Z/11ofNv2n4FLvpVgHZDe0HqX4=";
> +
> +    inherit tags;
> +
> +    env = {
> +      CGO_ENABLED = if cgoEnabled then "1" else "0";

```suggestion
      CGO_ENABLED = if enableX11 || stdenv.hostPlatform.isDarwin then "1" else "0";
```
