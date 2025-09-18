From: "leifhelm" <leifhelm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfuck: init at 0.1
Date: Thu, 18 Sep 2025 17:28:46 +0000
Message-ID: <444032.rc2360433559@nixpkgs.nixlore.dev>
In-Reply-To: <444032.rc2360100648@nixpkgs.nixlore.dev>
References: <444032@nixpkgs.nixlore.dev> <444032.rc2360100648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444032#discussion_r2360433559
X-GitHub-Login: leifhelm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elfuck/package.nix b/pkgs/by-name/el/elfuck/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "ELF packer for i386";
> +    downloadPage = "https://github.com/timhsutw/elfuck";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ leifhelm ];
> +    mainProgram = "elfuck";
> +    platforms = [ "i686-linux" ];

Well it packs better than upx for small binaries (~3 KiB). And the x86_64 build fails in a non trivial way because the decompressor assembly is linked into the application.
