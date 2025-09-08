From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juce: build Projucer and add projucerHook
Date: Mon, 08 Sep 2025 12:49:03 +0000
Message-ID: <438027.rc2330148462@nixpkgs.nixlore.dev>
In-Reply-To: <438027.patch.edcc227d0000@nixpkgs.nixlore.dev>
References: <438027@nixpkgs.nixlore.dev> <438027.patch.edcc227d0000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438027#discussion_r2330148462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/juce/projucer-hook.sh b/pkgs/by-name/ju/juce/projucer-hook.sh
> @@ -0,0 +1,47 @@
> [...]
> +
> +  Projucer --set-global-search-path linux defaultJuceModulePath @src@/modules
> +  if [ -n "${jucerUserModules-}" ]; then
> +    Projucer --set-global-search-path linux defaultUserModulePath "$jucerUserModules"
> +  fi
> +  Projucer --resave "${jucerFile:-$pname.jucer}"
> +
> +  preBuildHooks+=(projucerPreBuild)

Shouldn't the hook be added below like the configurePhase?
