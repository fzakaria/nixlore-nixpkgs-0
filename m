From: "bjsowa" <bjsowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysconfig: init at 1.28.0.4712
Date: Mon, 03 Aug 2026 09:28:08 +0000
Message-ID: <544280.rc3702753287@nixpkgs.nixlore.dev>
In-Reply-To: <544280.rc3648625890@nixpkgs.nixlore.dev>
References: <544280@nixpkgs.nixlore.dev> <544280.rc3648625890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544280#discussion_r3702753287
X-GitHub-Login: bjsowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysconfig/package.nix b/pkgs/by-name/sy/sysconfig/package.nix
> @@ -0,0 +1,178 @@
> [...]
> +    ln -sf ${package}/share/icons $out/share/icons
> +
> +    # The CLI is a plain node process (no GUI/GL deps), so it doesn't need
> +    # to run inside the FHS sandbox - expose it directly.
> +    ln -sf ${package}/bin/sysconfig-cli $out/bin/sysconfig-cli
> +  '';
> +  targetPkgs = _: [ libGL ];
> +}).overrideAttrs

`buildFHSEnv` only uses select arguments and doesn't pass all attributes to the final derivation.
