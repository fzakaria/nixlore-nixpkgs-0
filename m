From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhhyou-plugins: init at 0.67.0
Date: Tue, 28 Oct 2025 10:52:45 +0000
Message-ID: <456155.rc2469037651@nixpkgs.nixlore.dev>
In-Reply-To: <456155.patch.34cb8d1d0948@nixpkgs.nixlore.dev>
References: <456155@nixpkgs.nixlore.dev> <456155.patch.34cb8d1d0948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456155#discussion_r2469037651
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uh/uhhyou-plugins/package.nix b/pkgs/by-name/uh/uhhyou-plugins/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    patch -p1 -d lib/vst3sdk/vstgui4/ < ${./cairographicscontext.patch}
> +    patchShebangs lib/vst3sdk/vstgui4/vstgui/uidescription/editing/createuidescdata.sh
> +    export HOME=$TMPDIR
> +  '';
> +
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"
> +  ];

I'm pretty sure this is being set by default by `cmake.setupHook`.
