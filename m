From: "Kirottu" <Kirottu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wayvr: init at 26.1.2
Date: Sat, 10 Jan 2026 17:02:10 +0000
Message-ID: <478553.rc2678821045@nixpkgs.nixlore.dev>
In-Reply-To: <478553.patch.0465aeb80666@nixpkgs.nixlore.dev>
References: <478553@nixpkgs.nixlore.dev> <478553.patch.0465aeb80666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478553#discussion_r2678821045
X-GitHub-Login: Kirottu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayvr/package.nix b/pkgs/by-name/wa/wayvr/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +    homepage = "https://github.com/wlx-team/wayvr";
> +    license = with lib.licenses; [
> +      gpl3Only
> +      mit # wayvr-ipc
> +    ];
> +    maintainers = with lib.maintainers; [ Scrumplex ];
> +    platforms = lib.platforms.linux;
> +    mainProgram = "wlx-overlay-s";

This is incorrect, and will lead to the path returned by `lib.getExe` being invalid. Should be `mainProgram = "wayvr";`.
