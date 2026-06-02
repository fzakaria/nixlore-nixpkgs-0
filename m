From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgit: init at 1.1.3
Date: Tue, 02 Jun 2026 12:08:15 +0000
Message-ID: <518355.rc3341031751@nixpkgs.nixlore.dev>
In-Reply-To: <518355.rc3330546915@nixpkgs.nixlore.dev>
References: <518355@nixpkgs.nixlore.dev> <518355.rc3330546915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518355#discussion_r3341031751
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkgit/package.nix b/pkgs/by-name/pk/pkgit/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  postInstall = ''
> +    wrapProgram $out/bin/pkgit \
> +      --prefix PATH : ${lib.makeBinPath [ git ]}
> +  '';
> +
> +  doCheck = true;
> +
> +  nativeCheckInputs = [ versionCheckHook ];

Ok. So it would be best to remove the doCheck == true; (which is true by default). and the nativeCheckInputs (as versionCheckHook doesn't work in check phase.)

Besides that, everything looks go to me
