From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cline: init at 3.0.65
Date: Fri, 02 Oct 2026 06:09:35 +0000
Message-ID: <568905.rc4163285049@nixpkgs.nixlore.dev>
In-Reply-To: <568905.rc4162603185@nixpkgs.nixlore.dev>
References: <568905@nixpkgs.nixlore.dev> <568905.rc4162603185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568905#discussion_r4163285049
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cline/package.nix b/pkgs/by-name/cl/cline/package.nix
> @@ -0,0 +1,286 @@
> [...]
> +    # cannot exec them until they name a store interpreter. patchShebangs
> +    # skips symlinks, so it has to be pointed at the whole tree rather than
> +    # at the .bin directories themselves.
> +    patchShebangs node_modules apps sdk
> +
> +    # sdk/packages/* first: the CLI bundle inlines the built SDK output.
> +    bun run build:sdk
> +    bun -F @cline/cli build

Yep, done.
