From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krr: 1.7.1 -> 1.28.0
Date: Thu, 16 Jul 2026 05:02:17 +0000
Message-ID: <502031.rc3592753374@nixpkgs.nixlore.dev>
In-Reply-To: <502031.rc3557969971@nixpkgs.nixlore.dev>
References: <502031@nixpkgs.nixlore.dev> <502031.rc3557969971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502031#discussion_r3592753374
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prometrix/default.nix b/pkgs/development/python-modules/prometrix/default.nix
> @@ -3,44 +3,46 @@
> [...]
> +  pythonRelaxDeps = true;
> +
> +  pythonRemoveDeps = [
> +    # Transitive dependency version pins for CVE patches, not direct imports
> +    "fonttools"
> +    "idna"
> +    "pillow"
> +    "zipp"

Only `prometheus-api-client` is relaxed now. `zipp` still needs to be removed because it's an unused transitive CVE pin. Both have comments explaining why.
