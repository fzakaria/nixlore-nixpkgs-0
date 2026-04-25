From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] qt5.qtwebengine: drop
Date: Sat, 25 Apr 2026 21:03:03 +0000
Message-ID: <480196.rc3142565293@nixpkgs.nixlore.dev>
In-Reply-To: <480196.patch.ca8f12e88326@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev> <480196.patch.ca8f12e88326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196#discussion_r3142565293
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -836,6 +836,7 @@ mapAliases {
>    glew-egl = throw "'glew-egl' has been renamed to/replaced by 'glew'"; # Converted to throw 2025-10-27
>    glfw-wayland = throw "'glfw-wayland' has been renamed to/replaced by 'glfw'"; # Converted to throw 2025-10-27
>    glfw-wayland-minecraft = throw "'glfw-wayland-minecraft' has been renamed to/replaced by 'glfw3-minecraft'"; # Converted to throw 2025-10-27
> +  globalprotect-openconnect = throw "'globalprotect-openconnect' was removed because it was unmaintained in nixpkgs and depended on vulnerable qt5 webengine";

Maybe let’s say something like this so that it’s clear there’s a remediation path for those who need it:

```suggestion
  globalprotect-openconnect = throw "'globalprotect-openconnect' was removed because it was unmaintained in Nixpkgs and needed upgrading to the Tauri rewrite, as the old version depends on the removed Qt 5 WebEngine";
```

Also, needs the date added.
