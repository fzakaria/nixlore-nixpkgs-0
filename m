From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] installAgentSkills: init hook and convert various
Date: Mon, 31 Aug 2026 05:14:36 +0000
Message-ID: <558216.rc3891880398@nixpkgs.nixlore.dev>
In-Reply-To: <558216.rc3891542649@nixpkgs.nixlore.dev>
References: <558216@nixpkgs.nixlore.dev> <558216.rc3891542649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558216#discussion_r3891880398
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installAgentSkills/setup-hook.sh b/pkgs/by-name/in/installAgentSkills/setup-hook.sh
> @@ -0,0 +1,66 @@
> [...]
> +
> +installSkills() {
> +  if [ "${dontInstallAgentSkills-}" == 1 ]; then return; fi
> +
> +  # https://unix.stackexchange.com/questions/50692/executing-user-defined-function-in-a-find-exec-call
> +  shopt -s globstar
> +  for skill in **/SKILL.md; do
> +    installSkill "$(dirname $skill)"

oh hm i thought this check was part of the build process for hooks... guess i was wrong. thanks
