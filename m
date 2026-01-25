From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cygwin-dll-link: improvements from testing on native cygwin
Date: Sun, 25 Jan 2026 15:14:43 +0000
Message-ID: <476301.rc2725615079@nixpkgs.nixlore.dev>
In-Reply-To: <476301@nixpkgs.nixlore.dev>
References: <476301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476301#discussion_r2725615079
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/cygwin/cygwin-dll-link.sh b/pkgs/os-specific/cygwin/cygwin-dll-link.sh
> @@ -0,0 +1,142 @@
> [...]
> +    addToSearchPath _linkDeps_outputPath "${!output}/bin"
> +  done
> +}
> +
> +preFixupHooks+=(_addOutputDLLPaths)
> +
> +_dllDeps() {
> +  @objdump@ -p "$1" \

I decided to template this instead of using an environment variable.  I think it's unlikely a package would need to override this.
