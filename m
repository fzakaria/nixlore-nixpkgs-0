From: "tropf" <tropf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] log4brains: init at 1.1.0
Date: Tue, 26 Aug 2025 10:23:55 +0000
Message-ID: <436597.rc2300534737@nixpkgs.nixlore.dev>
In-Reply-To: <436597.rc2298460479@nixpkgs.nixlore.dev>
References: <436597@nixpkgs.nixlore.dev> <436597.rc2298460479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436597#discussion_r2300534737
X-GitHub-Login: tropf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/log4brains/package.nix b/pkgs/by-name/lo/log4brains/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  '';
> +
> +  # w/o yarn it just generated cryptic errors ENOENT
> +  #
> +  # There are some builds at runtime (marked as "hack" in the src),
> +  # hence we need node_modules set
> +  postInstall = ''
> +    wrapProgram $out/bin/log4brains \

switching dirs in `preInstall` worked, is applied
