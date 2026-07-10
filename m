From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krr: 1.7.1 -> 1.28.0
Date: Fri, 10 Jul 2026 09:51:16 +0000
Message-ID: <502031.rc3557969971@nixpkgs.nixlore.dev>
In-Reply-To: <502031.patch.59337f5954a1@nixpkgs.nixlore.dev>
References: <502031@nixpkgs.nixlore.dev> <502031.patch.59337f5954a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502031#discussion_r3557969971
X-GitHub-Login: doronbehar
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

I don't like how all python deps are relaxed - it it too excessive to relax them one by one? In general we should have good reasons to relax and remove each of these dependencies and a comment should explain that well.
