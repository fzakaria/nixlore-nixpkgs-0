From: "grandjeanlab" <grandjeanlab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octobot v2.1.1
Date: Thu, 02 Apr 2026 13:45:24 +0000
Message-ID: <505971.rc3028150852@nixpkgs.nixlore.dev>
In-Reply-To: <505971.rc3027395500@nixpkgs.nixlore.dev>
References: <505971@nixpkgs.nixlore.dev> <505971.rc3027395500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505971#discussion_r3028150852
X-GitHub-Login: grandjeanlab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octobot/package.nix b/pkgs/by-name/oc/octobot/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "OctoBot";
> +  version = "2.1.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/Drakkar-Software/${finalAttrs.pname}/releases/download/${finalAttrs.version}/${finalAttrs.pname}_linux_${archConfig.arch}";
> +    sha256 = archConfig.sha256;
> +  };

thank you so much for the feedback. I tried to go the `buildPythonApplication`, but struggled with package versions checks. I couldn't get a version that builds. it felt safer to use the developers' release version.
