From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Fri, 03 Apr 2026 13:01:04 +0000
Message-ID: <506150.rc3032777747@nixpkgs.nixlore.dev>
In-Reply-To: <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3032777747
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  in
> +  {
> +    pname = "mpm";
> +    version = "2026.3";
> +
> +    src = fetchurl {
> +      url = "https://ssd.mathworks.com/supportfiles/downloads/mpm/${finalAttrs.version}/${platformInfo.platform}/mpm";
> +      sha256 = platformInfo.hash;

In this codebase most fetchers use the unified `hash = "sha256-...";` attribute rather than `sha256 = ...`. Using `hash` here improves consistency and avoids the older per-algorithm attribute style.
```suggestion
      hash = platformInfo.hash;
```
