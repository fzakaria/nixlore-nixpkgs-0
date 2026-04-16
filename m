From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rvgl-launcher: init at 0.1.23.1030a4-rev1
Date: Thu, 16 Apr 2026 10:56:16 +0000
Message-ID: <501666.rc3092658728@nixpkgs.nixlore.dev>
In-Reply-To: <501666.patch.bfb0a06f75ea@nixpkgs.nixlore.dev>
References: <501666@nixpkgs.nixlore.dev> <501666.patch.bfb0a06f75ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501666#discussion_r3092658728
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rv/rvgl-launcher/package.nix b/pkgs/by-name/rv/rvgl-launcher/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +      platforms = lib.platforms.linux;
> +    };
> +  });
> +
> +in
> +buildFHSEnv {
> +  name = "rvgl-launcher";
> +  version = unwrapped.version;

`buildFHSEnv` wrappers in this codebase typically set `pname` (and inherit `version`) rather than setting `name` directly. Using `pname` keeps naming consistent (e.g., `pname`/`version` composition) and aligns with other `buildFHSEnv` packages like `pkgs/by-name/lu/lutris/package.nix`.
```suggestion
  pname = "rvgl-launcher";
  inherit (unwrapped) version;
```
