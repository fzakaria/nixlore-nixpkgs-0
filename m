From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cliproxyapi: init at 7.2.146
Date: Fri, 21 Aug 2026 20:48:37 +0000
Message-ID: <532540.rc3833612974@nixpkgs.nixlore.dev>
In-Reply-To: <532540.patch.764b86297198@nixpkgs.nixlore.dev>
References: <532540@nixpkgs.nixlore.dev> <532540.patch.764b86297198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532540#discussion_r3833612974
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cliproxyapi/package.nix b/pkgs/by-name/cl/cliproxyapi/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  vendorHash = "sha256-CrDp7MOr+AwJUhTovklXx3F1yaktQlvD7VYhYSY6VvY=";
> +
> +  subPackages = [ "cmd/server" ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.Version=${finalAttrs.version}"

Should we set those, too?

```
"-X main.Commit=v${finalAttrs.version}"
"-X main.BuildDate=1970-01-01"
```
