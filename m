From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sub-store: init at 2.20.61; sub-store-frontend: init at 2.15.85
Date: Fri, 19 Dec 2025 14:33:59 +0000
Message-ID: <472396.rc2635288339@nixpkgs.nixlore.dev>
In-Reply-To: <472396.patch.89c6819a44f2@nixpkgs.nixlore.dev>
References: <472396@nixpkgs.nixlore.dev> <472396.patch.89c6819a44f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472396#discussion_r2635288339
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sub-store-frontend/package.nix b/pkgs/by-name/su/sub-store-frontend/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  meta = {
> +    description = "Sub-Store Progressive Web App";
> +    homepage = "https://github.com/sub-store-org/Sub-Store-Front-End";
> +    changelog = "https://github.com/sub-store-org/Sub-Store-Front-End/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ moraxyc ];
> +    mainProgram = "sub-store-frontend";

The `mainProgram` attribute should not be set for a frontend package that produces static files. This package builds a Progressive Web App (static HTML/CSS/JS) and doesn't create any executable binary. The `mainProgram` metadata attribute is intended for packages that install executable programs, but this package only outputs a dist directory with static web assets.
```suggestion

```
