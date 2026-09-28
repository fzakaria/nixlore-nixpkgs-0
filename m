From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miracle-wm: 0.10.1 -> 0.11.2
Date: Mon, 28 Sep 2026 14:05:29 +0000
Message-ID: <567790.rc4123082845@nixpkgs.nixlore.dev>
In-Reply-To: <567790.patch.619e4b01499c@nixpkgs.nixlore.dev>
References: <567790@nixpkgs.nixlore.dev> <567790.patch.619e4b01499c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567790#discussion_r4123082845
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miracle-wm/package.nix b/pkgs/by-name/mi/miracle-wm/package.nix
> @@ -37,30 +37,16 @@
> [...]
> -  # Mir 2.29 compat, remove when version > 0.10.1 (97a40cd8879898062b2cf7b5d1f5252ffc3b8dce is more than just a compat change)
>    postPatch = ''
> -    substituteInPlace src/policy.{cpp,h} \
> -      --replace-fail 'handle_raise_window' 'handle_activate_window'
> -  ''
> -  + ''
>      substituteInPlace CMakeLists.txt \
>        --replace-fail 'DESTINATION lib' 'DESTINATION ''${CMAKE_INSTALL_LIBDIR}' \

Would be good to try to upstream this
