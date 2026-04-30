From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.prefab-ui: init at 0.19.1
Date: Thu, 30 Apr 2026 13:41:43 +0000
Message-ID: <510123.rc3168339703@nixpkgs.nixlore.dev>
In-Reply-To: <510123.rc3107559491@nixpkgs.nixlore.dev>
References: <510123@nixpkgs.nixlore.dev> <510123.rc3107559491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510123#discussion_r3168339703
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prefab-ui/default.nix b/pkgs/development/python-modules/prefab-ui/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  pyprojectAppendix = ''
> +    [tool.hatch.build.targets.sdist.force-include]
> +    "skills" = "src/prefab_ui/_root/skills"
> +
> +    [tool.hatch.build.targets.wheel.force-include]
> +    "skills" = "src/prefab_ui/_root/skills"
> +  '';
> +

After sleeping on this, I think it's better not to ignore this change; the SKILLS directory is used in a Python module that is importable from the package and could realistically be used by anyone, who would be surprised if this simply didn't work. I amended this commit and posted a PR upstream. The change is not imported as a patch using `fetchpatch` with a URL pointing at the immutable commit SHA.
