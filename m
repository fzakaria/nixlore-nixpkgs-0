From: "wenbin-liu" <wenbin-liu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add packages for seadrive-fuse, seadrive-gui
Date: Mon, 08 Dec 2025 13:32:14 +0000
Message-ID: <468353.rc2598658645@nixpkgs.nixlore.dev>
In-Reply-To: <468353.rc2597574825@nixpkgs.nixlore.dev>
References: <468353@nixpkgs.nixlore.dev> <468353.rc2597574825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468353#discussion_r2598658645
X-GitHub-Login: wenbin-liu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seadrive-gui/package.nix b/pkgs/by-name/se/seadrive-gui/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  # Use plain signature for target_link_libraries
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt --replace-fail \
> +      'CMAKE_MINIMUM_REQUIRED(VERSION 2.8.9)' \
> +      'CMAKE_MINIMUM_REQUIRED(VERSION 3.10)'; \
> +    substituteInPlace CMakeLists.txt --replace-fail \
> +    'TARGET_LINK_LIBRARIES(seadrive-gui PRIVATE Qt6::DBus)' \
> +    'TARGET_LINK_LIBRARIES(seadrive-gui Qt6::DBus)'

Fixed
