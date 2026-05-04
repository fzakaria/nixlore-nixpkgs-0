From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reitti: init at 4.0.5
Date: Mon, 04 May 2026 11:55:57 +0000
Message-ID: <516461.rc3181331532@nixpkgs.nixlore.dev>
In-Reply-To: <516461.patch.6ef9739ba8b5@nixpkgs.nixlore.dev>
References: <516461@nixpkgs.nixlore.dev> <516461.patch.6ef9739ba8b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516461#discussion_r3181331532
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reitti/package.nix b/pkgs/by-name/re/reitti/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/java
> +    cp target/*.jar $out/share/java/reitti.jar
> +
> +    mkdir -p $out/bin
> +    makeWrapper ${openjdk25}/bin/java $out/bin/reitti \

Can we use a minimal openjdk here? You can find the modules with jdeps.
