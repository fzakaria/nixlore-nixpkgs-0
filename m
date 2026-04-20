From: "taylorhoward92" <taylorhoward92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-tools: init at 2.0.4
Date: Mon, 20 Apr 2026 10:29:39 +0000
Message-ID: <432725.rc3109970225@nixpkgs.nixlore.dev>
In-Reply-To: <432725.patch.54bdb7790a80@nixpkgs.nixlore.dev>
References: <432725@nixpkgs.nixlore.dev> <432725.patch.54bdb7790a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432725#discussion_r3109970225
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-tools/package.nix b/pkgs/by-name/gz/gz-tools/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  meta = {
> +    description = "Gazebo Sim tools collection";
> +    homepage = "https://gazebosim.org/";
> +    downloadPage = "https://github.com/gazebosim/gz-tools";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ guelakais ];
> +    platforms = lib.platforms.all;

It could be worth narrowing this as`platforms = lib.platforms.all` includes `mingw`, `wasi`, and other platforms that have never been built. Perhaps use `lib.platforms.linux ++ lib.platforms.darwin`.
