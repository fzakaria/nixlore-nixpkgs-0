From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] run0-sudo-shim: init at 1.3.1
Date: Fri, 12 Jun 2026 13:53:11 +0000
Message-ID: <531037.rc3403840239@nixpkgs.nixlore.dev>
In-Reply-To: <531037.rc3403798770@nixpkgs.nixlore.dev>
References: <531037@nixpkgs.nixlore.dev> <531037.rc3403798770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531037#discussion_r3403840239
X-GitHub-Login: zimward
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

the idea behind this is to prevent some confusion attack where a malicious actor would change PATH so that it points at a malicious run0 that could wait for an authentication and inject commands. though i might say that in this scenarios one is already PWNED beyond saving anyways
