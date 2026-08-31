From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] _3code: init at 0.8.4
Date: Mon, 31 Aug 2026 16:26:43 +0000
Message-ID: <544676.rc3896344846@nixpkgs.nixlore.dev>
In-Reply-To: <544676.patch.553c5124ce2d@nixpkgs.nixlore.dev>
References: <544676@nixpkgs.nixlore.dev> <544676.patch.553c5124ce2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544676#discussion_r3896344846
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_3/_3code/package.nix b/pkgs/by-name/_3/_3code/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  postInstall = ''
> +    mv $out/bin/threecode $out/bin/3code
> +    wrapProgram $out/bin/3code \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ dbus ]}
> +  '';
> +
> +  passthru.tests.version = testers.testVersion {

there is a hook for this, idk the name, ask your llm, it will find out
