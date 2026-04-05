From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] freshrss: fix CVE-2025-62166
Date: Sun, 05 Apr 2026 12:42:19 +0000
Message-ID: <506917.rc3036819462@nixpkgs.nixlore.dev>
In-Reply-To: <506917.patch.bda8662f3205@nixpkgs.nixlore.dev>
References: <506917@nixpkgs.nixlore.dev> <506917.patch.bda8662f3205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506917#discussion_r3036819462
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/freshrss/default.nix b/pkgs/servers/web-apps/freshrss/default.nix
> @@ -18,6 +19,15 @@ stdenvNoCC.mkDerivation rec {
> [...]
>    };
>  
> +  patches = [
> +    # fix https://nvd.nist.gov/vuln/detail/CVE-2025-62166
> +    (fetchpatch {
> +      name = "CVE-2025-62166.patch";
> +      url = "https://github.com/FreshRSS/FreshRSS/commit/60cf5ea297a17db861e73cd65d7b7862bd6bcc24.patch";
> +      sha256 = "sha256-PzfPnsRMz0SDkXss3zH7rojt6J/2+9g1xnxUnDC/eBg=";

```suggestion
      hash = "sha256-PzfPnsRMz0SDkXss3zH7rojt6J/2+9g1xnxUnDC/eBg=";
```
