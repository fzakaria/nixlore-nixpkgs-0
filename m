From: "threadexio" <threadexio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fabric-servers: init at 1.14-1.21.7
Date: Tue, 15 Jul 2025 07:33:47 +0000
Message-ID: <425221.rc2206667631@nixpkgs.nixlore.dev>
In-Reply-To: <425221.rc2206501022@nixpkgs.nixlore.dev>
References: <425221@nixpkgs.nixlore.dev> <425221.rc2206501022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425221#discussion_r2206667631
X-GitHub-Login: threadexio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fabric-servers/derivation.nix b/pkgs/games/fabric-servers/derivation.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +    inherit (final) url hash;
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  dontUnpack = true;
> +  dontBuild = true;

The source is a java `.jar` file that we just copy to the derivation's output as-is. We don't want Nix to try and unpack the JAR (it throws an error that it can't) because we would then have to repack it. The fact that the `buildPhase` exits quietly isn't a problem. There is nothing to do in the `buildPhase` anyway. Is there a more correct way to approach this?
