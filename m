From: "Joelgranados" <Joelgranados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvfn: init at 5.1.0
Date: Fri, 15 Aug 2025 08:35:38 +0000
Message-ID: <433639.rc2278538874@nixpkgs.nixlore.dev>
In-Reply-To: <433639.rc2276494564@nixpkgs.nixlore.dev>
References: <433639@nixpkgs.nixlore.dev> <433639.rc2276494564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433639#discussion_r2278538874
X-GitHub-Login: Joelgranados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvfn/package.nix b/pkgs/by-name/li/libvfn/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  postPatch = ''
> +    patchShebangs scripts/trace.pl scripts/ctags.sh scripts/sparse.py
> +  '';
> +
> +  mesonFlags = [
> +    "-Ddocs=disabled"
> +    "-Dlibnvme=disabled"
> +    "-Dprofiling=false"

Actually, scratch that. I'll leave it off by default in order to reduce the dependencies of the build (sphinx ...) and the like.
