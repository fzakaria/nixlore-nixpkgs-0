From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm-values-schema-json: init at 2.3.1
Date: Thu, 04 Dec 2025 20:23:11 +0000
Message-ID: <467659.rc2590460232@nixpkgs.nixlore.dev>
In-Reply-To: <467659.patch.bbb65f0656df@nixpkgs.nixlore.dev>
References: <467659@nixpkgs.nixlore.dev> <467659.patch.bbb65f0656df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467659#discussion_r2590460232
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-values-schema-json.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-values-schema-json.nix
> @@ -0,0 +1,45 @@
> [...]
> +  # NOTE: Remove the install and upgrade hooks.
> +  postPatch = ''
> +    sed -i '/^hooks:/,+2 d' plugin.yaml
> +  '';
> +
> +  postInstall = ''
> +    install -dm755 $out/${pname}
> +    mv $out/bin $out/${pname}/

use `InstallBin`, don't use pname—hardcode the package
