From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea-cli: init at 2.0.0
Date: Fri, 13 Nov 2026 19:59:20 +0000
Message-ID: <586962.rc4567988838@nixpkgs.nixlore.dev>
In-Reply-To: <586962.rc4560719463@nixpkgs.nixlore.dev>
References: <586962@nixpkgs.nixlore.dev> <586962.rc4560719463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586962#discussion_r4567988838
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitea-cli/package.nix b/pkgs/by-name/gi/gitea-cli/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  vendorHash = "sha256-xj93kLq4uEuMymf/sdmZOz/pjfWAXbxnu9K2Xpis8PU=";
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  ldflags = [
> +    "-X gitea.dev/cli/internal/version.Version=${finalAttrs.version}"
> +    "-X gitea.dev/cli/internal/version.Tags=nixpkgs"

I agree. One area it shows is in the version output.

```
$ gt version
gt version 1.2.0
https://gitea.com/gitea/cli/releases/tag/v1.2.0
built with go1.27.3 (tags: nixpkgs)
```
