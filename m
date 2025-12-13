From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-webring: init at 2024-12-18, nixos/go-webring: init module
Date: Sat, 13 Dec 2025 22:34:18 +0000
Message-ID: <448026.rc2616569617@nixpkgs.nixlore.dev>
In-Reply-To: <448026.patch.4ac79e0ba333@nixpkgs.nixlore.dev>
References: <448026@nixpkgs.nixlore.dev> <448026.patch.4ac79e0ba333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448026#discussion_r2616569617
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/go-webring.nix b/nixos/modules/services/web-apps/go-webring.nix
> @@ -0,0 +1,153 @@
> [...]
> +      host = mkOption {
> +        type = types.str;
> +        description = "Host this webring runs on, primarily used for validation";
> +        example = "my-webri.ng";
> +      };
> +
> +      homePageTemplate = mkOption {
> +        type = types.path;

The type for homePageTemplate is set to types.path, but in the test file it's being assigned a string value. This will cause a type mismatch error. The type should be either types.str to accept inline templates or types.either types.path types.lines to support both file paths and inline content.
```suggestion
        type = types.either types.path types.lines;
```
