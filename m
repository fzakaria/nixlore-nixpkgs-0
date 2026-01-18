From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapret2: init at 0.8.3
Date: Sun, 18 Jan 2026 18:13:10 +0000
Message-ID: <478977.rc2702614186@nixpkgs.nixlore.dev>
In-Reply-To: <478977.patch.84d4b1cc2bb0@nixpkgs.nixlore.dev>
References: <478977@nixpkgs.nixlore.dev> <478977.patch.84d4b1cc2bb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478977#discussion_r2702614186
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapret2/package.nix b/pkgs/by-name/za/zapret2/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +    }
> +  '';
> +
> +  meta = with lib; {
> +    description = "Anti-DPI software for bypassing DPI systems";
> +    homepage = "https://github.com/bol-van/zapret2";
> +    license = licenses.mit;
> +    platforms = platforms.linux;

~~Would be nice to have Darwin support~~, if you just set the make target to `if stdenv.hostPlatform.isLinux then "systemd" else "bsd"` and use `lib.optionals` for all the Linux libraries and `lib.optionalString` for the Linux installation stuff, it works on Darwin

edit: zapret2 doesn't have tpws, so Darwin is a dead end, but it would still apply to other BSD's
