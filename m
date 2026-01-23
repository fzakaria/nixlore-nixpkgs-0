From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: use pname and version instead of name
Date: Fri, 23 Jan 2026 20:11:38 +0000
Message-ID: <481716.rc2722683114@nixpkgs.nixlore.dev>
In-Reply-To: <481716.patch.b0fdb2e32a74@nixpkgs.nixlore.dev>
References: <481716@nixpkgs.nixlore.dev> <481716.patch.b0fdb2e32a74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481716#discussion_r2722683114
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
> @@ -283,7 +284,7 @@ let
>                  unset ANDROID_HOME
>                fi
>              ''}
> -            exec ${fhsEnv}/bin/${drvName}-fhs-env ${lib.getExe androidStudio} "$@"
> +            exec ${lib.getExe fhsEnv} ${lib.getExe androidStudio} "$@"

I can't easily tell from a glance where `mainProgram` is set, but if this works, LGTM.
