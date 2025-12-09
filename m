From: "p-h" <p-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: fix cross-build
Date: Tue, 09 Dec 2025 23:47:47 +0000
Message-ID: <467142.rc2604717713@nixpkgs.nixlore.dev>
In-Reply-To: <467142.rc2596500773@nixpkgs.nixlore.dev>
References: <467142@nixpkgs.nixlore.dev> <467142.rc2596500773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467142#discussion_r2604717713
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus/package.nix b/pkgs/by-name/pr/prometheus/package.nix
> @@ -55,48 +56,71 @@ buildGoModule (finalAttrs: {
>      hash = "sha256-oOEvNZFlYtTNBsn+B2pAWXi0A2oJ6IAo7V8bOLtjfCM=";
>    };
>  
> +  buildHostGenerated = buildPackages.buildGoModule {

I actually like this solution much more. It's also much more self-evident what it does.
