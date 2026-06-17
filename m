From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] concord-tui: init at 2.2.2
Date: Wed, 17 Jun 2026 15:03:28 +0000
Message-ID: <525608.rc3429211254@nixpkgs.nixlore.dev>
In-Reply-To: <525608.patch.12c24e84fd56@nixpkgs.nixlore.dev>
References: <525608@nixpkgs.nixlore.dev> <525608.patch.12c24e84fd56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525608#discussion_r3429211254
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concord-tui/package.nix b/pkgs/by-name/co/concord-tui/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "Feature-rich TUI client for Discord, written in Rust";
> +    homepage = "https://github.com/chojs23/concord";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ Simon-Weij ];
> +    platforms = lib.platforms.linux;

since it's multiplatform, you can drop this line (it defaults to supported Rust platforms), cuz it makes `isLinux` reduntant (and doesn't let one build it on Darwin)
