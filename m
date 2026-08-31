From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] installAgentSkills: init hook and convert various
Date: Mon, 31 Aug 2026 03:38:51 +0000
Message-ID: <558216.rc3891542647@nixpkgs.nixlore.dev>
In-Reply-To: <558216.patch.6d1c411f17c9@nixpkgs.nixlore.dev>
References: <558216@nixpkgs.nixlore.dev> <558216.patch.6d1c411f17c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558216#discussion_r3891542647
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installAgentSkills/setup-hook.sh b/pkgs/by-name/in/installAgentSkills/setup-hook.sh
> @@ -0,0 +1,66 @@
> [...]
> +  if [ -z "${pname}" ]; then
> +    nixErrorLog "error: variable pname is unset"
> +    exit 1
> +  fi
> +
> +  nixInfoLog "installing skill $1"
> +  mkdir -p "$out/share/skills/${pname}"
> +  cp -RL "$1" "$out/share/skills/${pname}/"

`cp -RL` silently merges duplicate skill names, please fail when the destination already exists.
