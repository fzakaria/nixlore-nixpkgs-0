From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argonaut: init at 2.14.1
Date: Fri, 30 Jan 2026 13:24:24 +0000
Message-ID: <474068.rc2746264922@nixpkgs.nixlore.dev>
In-Reply-To: <474068.rc2713971831@nixpkgs.nixlore.dev>
References: <474068@nixpkgs.nixlore.dev> <474068.rc2713971831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474068#discussion_r2746264922
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argonaut/package.nix b/pkgs/by-name/ar/argonaut/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  vendorHash = "sha256-xln/WmZbi0+rHqMMHRgt0ar/EaBDNscCsd/NckJZnMw=";
> +  proxyVendor = true;
> +  subPackages = [ "cmd/app" ];
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.appVersion=${finalAttrs.version}"
> +    "-X main.commit=${finalAttrs.src.rev}"

I looked into this a little more since my last comment. I originally assumed `src.rev` would be fully resolved to the commit SHA, but that is not the case. Instead, it is resolved only to `refs/tags/${src.tag}`.

To me, having the more complete reference still feels _slightly_ preferable to me over simply repeating the tag itself verbatim. But the upside is certainly much smaller than I had initially thought.
