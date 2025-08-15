From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cctv-viewer: init at 0.1.9-unstable-2025-06-13
Date: Fri, 15 Aug 2025 17:08:03 +0000
Message-ID: <433424.rc2279515719@nixpkgs.nixlore.dev>
In-Reply-To: <433424.patch.d068f46f9173@nixpkgs.nixlore.dev>
References: <433424@nixpkgs.nixlore.dev> <433424.patch.d068f46f9173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433424#discussion_r2279515719
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cctv-viewer/package.nix b/pkgs/by-name/cc/cctv-viewer/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Viewer and mounter for video streams";
> +    homepage = "https://cctv-viewer.org";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ teohz ];
> +    platforms = platforms.linux;
> +  };

We're trying to get rid of `meta = with lib`, see #371862.

```suggestion
  meta = {
    description = "Viewer and mounter for video streams";
    homepage = "https://cctv-viewer.org";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ teohz ];
    platforms = lib.platforms.linux;
  };
```
