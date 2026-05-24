From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-desktop-bin: init at 3.6.2
Date: Sun, 24 May 2026 14:11:25 +0000
Message-ID: <514489.rc3294781471@nixpkgs.nixlore.dev>
In-Reply-To: <514489.patch.1ccf711b92e9@nixpkgs.nixlore.dev>
References: <514489@nixpkgs.nixlore.dev> <514489.patch.1ccf711b92e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514489#discussion_r3294781471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-desktop-bin/package.nix b/pkgs/by-name/gi/github-desktop-bin/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +let
> +  cpuName =
> +    {
> +      x86_64 = "x64";
> +      aarch64 = "arm64";
> +    }
> +    .${stdenvNoCC.hostPlatform.parsed.cpu.name};

This is missing an or throw to fix eval on x86_64-linux
