From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krename: re-init at 5.0.60
Date: Sun, 07 Sep 2025 15:52:39 +0000
Message-ID: <440935.rc2328739781@nixpkgs.nixlore.dev>
In-Reply-To: <440935.rc2328715425@nixpkgs.nixlore.dev>
References: <440935@nixpkgs.nixlore.dev> <440935.rc2328715425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440935#discussion_r2328739781
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krename/package.nix b/pkgs/by-name/kr/krename/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  env.NIX_LDFLAGS = "-ltag";
> +
> +  meta = {
> +    description = "Powerful batch renamer for KDE";
> +    mainProgram = "krename";
> +    homepage = "https://kde.org/applications/utilities/krename/";
> +    license = lib.licenses.gpl2;

Good point. I had a look at a few of the source files - they all mention gpl2 or later. *But* there are a few *other* license files here https://invent.kde.org/utilities/krename/-/tree/master/LICENSES?ref_type=heads - including gpl2 only, but without going through all the sources (some of which have *no* mention of any license) it's rather hard to tell. So based on the ones I saw, let's at least change this to `gpl2Plus`.
