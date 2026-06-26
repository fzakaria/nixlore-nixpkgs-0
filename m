From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-desktop: init at 1.0.21
Date: Fri, 26 Jun 2026 07:17:40 +0000
Message-ID: <535519.rc3479777407@nixpkgs.nixlore.dev>
In-Reply-To: <535519.patch.4daf8ee6e769@nixpkgs.nixlore.dev>
References: <535519@nixpkgs.nixlore.dev> <535519.patch.4daf8ee6e769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535519#discussion_r3479777407
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-copilot-desktop/package.nix b/pkgs/by-name/gi/github-copilot-desktop/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +      fetchurl {
> +        url = "https://github.com/github/app/releases/download/v${finalAttrs.version}/GitHub-Copilot-darwin-${arch}.tar.gz";
> +        hash =
> +          {
> +            x86_64-darwin = "sha256-UEB61mCS/GSvLJfKWKcQhdcfgm1n9znhhbv2SYBtutM=";
> +            aarch64-darwin = "sha256-3jHRpWjXQ0SazKAgOXyQPDuDFbMlXZMMdSrj2j2M2vw=";
> +          }
> +          .${system};

`hash` selection uses `.${system}` without a fallback, so unsupported systems will error with a generic “attribute missing” (and evaluation may hit this before `arch` throws). Use the same `or throwSystem` pattern as for `arch` for a clearer error message.
