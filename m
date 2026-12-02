From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shellhub-agent: 0.25.1 -> 0.32.0
Date: Wed, 02 Dec 2026 00:00:55 +0000
Message-ID: <596180.rc4762791977@nixpkgs.nixlore.dev>
In-Reply-To: <596180.patch.e5974dd7e371@nixpkgs.nixlore.dev>
References: <596180@nixpkgs.nixlore.dev> <596180.patch.e5974dd7e371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596180#discussion_r4762791977
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shellhub-agent/package.nix b/pkgs/by-name/sh/shellhub-agent/package.nix
> @@ -12,25 +12,29 @@
> [...]
>    ldflags = [
>      "-s"
>      "-w"
>      "-X main.AgentVersion=v${finalAttrs.version}"
>    ];
>  
> +  checkFlags = [
> +    "-skip=^Test(Exec_NonPty_SucceedingCommand|Exec_DeliversASignalToTheCommand|Exec_IgnoresAnUnknownSignal)$"

These tests can be executed if you substitute `/bin/true` with `${coreutils}/bin/true` (and others).

(With help from GPT-6.2-Sol)
