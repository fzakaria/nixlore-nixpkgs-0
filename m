From: "rachalaraj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: extract shared builder, init at 1.92.144
Date: Thu, 23 Jul 2026 15:40:28 +0000
Message-ID: <540488.rc3639424173@nixpkgs.nixlore.dev>
In-Reply-To: <540488.rc3639140219@nixpkgs.nixlore.dev>
References: <540488@nixpkgs.nixlore.dev> <540488.rc3639140219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540488#discussion_r3639424173
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8466,6 +8466,9 @@ with pkgs;
>  
>    bitwig-studio = bitwig-studio6;
>  
> +  brave = (callPackage ../applications/networking/browsers/brave { }).brave;

This follows the same pattern as `firefox`/`firefox-esr-*` in `pkgs/applications/networking/browsers/firefox/`. The by-name convention requires each package directory to be self-contained with no cross-directory references — but `brave` and `brave-origin` share a common builder (`make-brave.nix`), which can't live inside one by-name dir and be referenced by the other. Moving both into `pkgs/applications/networking/browsers/brave/` with a shared `default.nix` returning an attrset avoids that restriction cleanly.
