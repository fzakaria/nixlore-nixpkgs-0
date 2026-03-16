From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: pin python-roborock to 4.15.0 for 2026.2.x compatibility
Date: Mon, 16 Mar 2026 21:05:29 +0000
Message-ID: <500419.rc2942974433@nixpkgs.nixlore.dev>
In-Reply-To: <500419.patch.1ded7385ea28@nixpkgs.nixlore.dev>
References: <500419@nixpkgs.nixlore.dev> <500419.patch.1ded7385ea28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500419#discussion_r2942974433
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -160,6 +160,29 @@ let
> [...]
> +      python-roborock = super.python-roborock.overridePythonAttrs (oldAttrs: rec {
> +        version = "4.15.0";
> +        src = fetchFromGitHub {
> +          inherit (oldAttrs.src) owner repo;
> +          tag = "v${version}";
> +          hash = "sha256-M1LAAQRzJkVQKHin/SUEEVVgFKFCbYbZ2NZ8vSwT+1Y=";
> +        };
> +        dependencies = (lib.filter (dep: (dep.pname or "") != "pyrate-limiter") (oldAttrs.dependencies or [ ])) ++ [

We do not do such filters on dependencies. It should be on the same level as python-roborock.
