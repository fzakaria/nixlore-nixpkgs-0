From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.codediff-nvim: cleanup build files
Date: Thu, 02 Apr 2026 12:13:24 +0000
Message-ID: <505975.rc3027683935@nixpkgs.nixlore.dev>
In-Reply-To: <505975.rc3027569122@nixpkgs.nixlore.dev>
References: <505975@nixpkgs.nixlore.dev> <505975.rc3027569122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505975#discussion_r3027683935
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/codediff-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/codediff-nvim/default.nix
> @@ -36,6 +36,11 @@ vimUtils.buildVimPlugin rec {
>      ln -s ${stdenv.cc.cc.lib}/lib/libgomp.so.1 $out/libgomp.so.1
>    '';
>  
> +  # Cleanup
> +  preCheck = ''

Even though `checkPhase` is empty here, I think clearing temp files before running tests is a good preemptive measure to prevent environment contamination. But placing it in `preInstall` is also ok.
