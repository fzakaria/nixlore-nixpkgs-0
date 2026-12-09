From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] run0-sudo-shim: init at 1.3.1
Date: Wed, 09 Dec 2026 17:21:44 +0000
Message-ID: <531037.rc4860691092@nixpkgs.nixlore.dev>
In-Reply-To: <531037.rc3403798770@nixpkgs.nixlore.dev>
References: <531037@nixpkgs.nixlore.dev> <531037.rc3403798770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531037#discussion_r4860691092
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/run0-sudo-shim/package.nix b/pkgs/by-name/ru/run0-sudo-shim/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  cargoHash = "sha256-ly2e2x1Z1XEXblGqWi+/r5q2FmvpekVfzGVGm+S1xio=";
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  env = {
> +    POLKIT_STDIN_AGENT = lib.getExe polkit-stdin-agent;
> +    RUN0 = lib.getExe' systemd "run0";

it falls back to using run0 from $PATH, so you can just `wrapProgram ... --set PATH ...` or such
