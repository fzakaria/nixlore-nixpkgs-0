From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreqos: init at 2.2
Date: Thu, 20 Aug 2026 15:58:50 +0000
Message-ID: <549846.rc3823218368@nixpkgs.nixlore.dev>
In-Reply-To: <549846.rc3822895192@nixpkgs.nixlore.dev>
References: <549846@nixpkgs.nixlore.dev> <549846.rc3822895192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549846#discussion_r3823218368
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libreqos/package.nix b/pkgs/by-name/li/libreqos/package.nix
> @@ -0,0 +1,184 @@
> [...]
> +    mv "$out"/lib/liblqos_python.so "$libreqosDir"/
> +    ln -s "$out"/bin/* "$libreqosDir"/bin/
> +
> +    # web
> +    cp -r lqosd/src/node_manager/static2 "$libreqosDir"/bin/
> +    cp -r lqosd/src/node_manager/js_build/out/* "$libreqosDir"/bin/static2/
> +
> +    ${lib.getExe' pythonEnv "python3"} -m compileall -q --invalidation-mode checked-hash "$libreqosDir"

lib.getExe reads the binary from meta.mainProgram. In let you would define only the python3.withPackages part and when you use you just lib.getExe pythonEnv and that's it, Nix magic does the rest
