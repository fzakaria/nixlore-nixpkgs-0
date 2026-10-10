From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installAgentSkills: skip in fixed-output derivations
Date: Sat, 10 Oct 2026 20:58:30 +0000
Message-ID: <572305.rc4239183492@nixpkgs.nixlore.dev>
In-Reply-To: <572305.patch.e07153e5aa93@nixpkgs.nixlore.dev>
References: <572305@nixpkgs.nixlore.dev> <572305.patch.e07153e5aa93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572305#discussion_r4239183492
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installAgentSkills/setup-hook.sh b/pkgs/by-name/in/installAgentSkills/setup-hook.sh
> @@ -69,6 +69,10 @@ installSkill() {
>  installSkills() {
>    if [ "${dontInstallAgentSkills-}" == 1 ]; then return; fi
>  
> +  # Fixed-output derivations can inherit this hook through nativeBuildInputs.
> +  # Installing skills there would alter the output and break its hash.
> +  if [ -n "${outputHash-}" ]; then return; fi

```suggestion
  # Fixed-output derivations like goModules can inherit this hook through nativeBuildInputs.
  # Installing skills there would alter the output and break its hash.
  if [ -n "${outputHash-}" ]; then return; fi
```
