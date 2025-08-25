From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piliplus: init at 1.1.4.1
Date: Mon, 25 Aug 2025 05:50:53 +0000
Message-ID: <436676.rc2297178640@nixpkgs.nixlore.dev>
In-Reply-To: <436676.rc2297138514@nixpkgs.nixlore.dev>
References: <436676@nixpkgs.nixlore.dev> <436676.rc2297138514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436676#discussion_r2297178640
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piliplus/package.nix b/pkgs/by-name/pi/piliplus/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +  preBuild = ''
> +    lib/scripts/build.sh
> +  '';
> +
> +  postInstall = ''
> +    # The app attempts to get the total size of TMPDIR at startup.
> +    wrapProgramShell $out/bin/piliplus \

Not sure why but it would cause `#error makeCWrapper: Unknown argument --run`.
