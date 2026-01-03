From: "Danl2620" <Danl2620@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> {0.11.1, 0.12.2, 0.13.1}
Date: Sat, 03 Jan 2026 03:05:19 +0000
Message-ID: <476455.rc2658675811@nixpkgs.nixlore.dev>
In-Reply-To: <476455.patch.add0b2ae1423@nixpkgs.nixlore.dev>
References: <476455@nixpkgs.nixlore.dev> <476455.patch.add0b2ae1423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476455#discussion_r2658675811
X-GitHub-Login: Danl2620
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracy/package.nix b/pkgs/by-name/tr/tracy/package.nix
> @@ -22,109 +26,186 @@
> [...]
> +      ++ lib.optionals (stdenv.hostPlatform.isDarwin || (stdenv.hostPlatform.isLinux && !withWayland)) [
> +        glfw
> +      ];
> +
> +      cmakeFlags = [
> +        "-DDOWNLOAD_CAPSTONE=off"
> +        "-DTRACY_STATIC=off"
> +        "-DCPM_LOCAL_PACKAGES_ONLY=on"

```suggestion
        (lib.cmakeBool "DOWNLOAD_CAPSTONE" false)
        (lib.cmakeBool "TRACY_STATIC" false)
        (lib.cmakeBool "CPM_LOCAL_PACKAGES_ONLY" true)
```
