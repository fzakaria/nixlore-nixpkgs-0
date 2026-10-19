From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magpie: init at 0.1.1290
Date: Mon, 19 Oct 2026 11:09:20 +0000
Message-ID: <575839.rc4313104812@nixpkgs.nixlore.dev>
In-Reply-To: <575839.patch.6010c68c6ffe@nixpkgs.nixlore.dev>
References: <575839@nixpkgs.nixlore.dev> <575839.patch.6010c68c6ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575839#discussion_r4313104812
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magpie/package.nix b/pkgs/by-name/ma/magpie/package.nix
> @@ -0,0 +1,201 @@
> [...]
> +        ${lib.optionalString withBun "--set MAGPIE_BUN ${lib.getExe bun}"} \
> +        ${lib.optionalString stdenv.hostPlatform.isLinux "--prefix PATH : ${lib.makeBinPath [ xdg-utils ]}"}
> +    ''
> +    # After the wrapper exists. A linker signature does not seal Info.plist
> +    # or the resources, so codesign rejects the bundle.
> +    + lib.optionalString (withGui && stdenv.hostPlatform.isDarwin) ''
> +      /usr/bin/codesign --force --sign - "$out/Applications/magpie.app"
> +    '';

Will autoSignDarwinBinariesHook work?
