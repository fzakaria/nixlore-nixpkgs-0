From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] the-island-of-linux: init at 1.1.3
Date: Thu, 10 Dec 2026 09:32:19 +0000
Message-ID: <600246.rc4870171860@nixpkgs.nixlore.dev>
In-Reply-To: <600246.patch.bffe547cbff9@nixpkgs.nixlore.dev>
References: <600246@nixpkgs.nixlore.dev> <600246.patch.bffe547cbff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600246#discussion_r4870171860
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210093219.ueGrIiWjowv4hFeFJ_dDGCZcj4_36Rac_3MyOHCueb8@z>

> diff --git a/pkgs/by-name/th/the-island-of-linux/package.nix b/pkgs/by-name/th/the-island-of-linux/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +
> +    substitute systemd/island-resource-guard.service.in \
> +      "$out/lib/systemd/user/island-resource-guard.service" \
> +      --replace-fail "@RESOURCE_GUARD_PY@" "$out/share/plasma/plasmoids/com.arvin.dynamicisland/contents/code/resource_guard.py" \
> +      --replace-fail "/usr/bin/python3" "${pythonEnv}/bin/python3"
> +
> +    runHook postInstall
> +  '';

I’m actually a bit puzzled. You’re already using Nix in your repository for the development of this package. If your package is therefore already geared toward a Nix environment, how is it that you still have to do so much patching? Couldn’t you simply write your program in such a way that this is no longer necessary?
