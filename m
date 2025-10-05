From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add upmpdcli (and dependencies)
Date: Sun, 05 Oct 2025 04:26:39 +0000
Message-ID: <438210.rc2404268001@nixpkgs.nixlore.dev>
In-Reply-To: <438210.patch.be7172b965c1@nixpkgs.nixlore.dev>
References: <438210@nixpkgs.nixlore.dev> <438210.patch.be7172b965c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438210#discussion_r2404268001
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upmpdcli/package.nix b/pkgs/by-name/up/upmpdcli/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    wrapProgram $out/share/upmpdcli/cdplugins/uprcl/uprcl-app.py \
> +      --prefix PYTHONPATH : $out/share/upmpdcli/cdplugins/uprcl:$out/share/upmpdcli/cdplugins/pycommon:${recoll'}/${python3.sitePackages}:${mutagen'}/${python3.sitePackages}
> +  '';
> +
> +  meta = {
> +    description = "UPnP renderer front-end for MPD";
> +
> +    license = "BSD-style";

I just checked `COPYING`, isn't this `LGPL 2`? `meson.build` seems to suggest the same. Have you checked the other packages?
