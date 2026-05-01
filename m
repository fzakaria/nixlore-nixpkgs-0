From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headlamp, headlamp-server, headlamp-frontend: init at 0.41.0
Date: Fri, 01 May 2026 20:43:59 +0000
Message-ID: <504779.rc3175141686@nixpkgs.nixlore.dev>
In-Reply-To: <504779.patch.3711f251d961@nixpkgs.nixlore.dev>
References: <504779@nixpkgs.nixlore.dev> <504779.patch.3711f251d961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504779#discussion_r3175141686
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headlamp/package.nix b/pkgs/by-name/he/headlamp/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +      --prefix PATH : ${headlamp-server}/bin
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru = {
> +    frontend = headlamp-frontend;
> +  };

PR description says `headlamp-server` is exposed standalone via `passthru.server`, but this derivation only exposes `passthru.frontend`. If that exposure is intended for consumers, add `server = headlamp-server;` to `passthru` (or adjust the PR description to match the actual API).
