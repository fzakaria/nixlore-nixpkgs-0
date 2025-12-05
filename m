From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: pycharm/idea unified builds; deprecate writerside & aqua
Date: Fri, 05 Dec 2025 13:26:38 +0000
Message-ID: <466331.rc2592693337@nixpkgs.nixlore.dev>
In-Reply-To: <466331.patch.2843a9ae458e@nixpkgs.nixlore.dev>
References: <466331@nixpkgs.nixlore.dev> <466331.patch.2843a9ae458e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466331#discussion_r2592693337
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -390,13 +367,74 @@ rec {
> [...]
> +    _pycharm-oss
> +  );
> +
> +  pycharm-professional = lib.warnOnInstantiate "'jetbrains.pycharm-professional' has been renamed to/replaced by 'jetbrains.pycharm'" _pycharm;
> +
> +  writerside =
> +    lib.warnOnInstantiate
> +      "jetbrains.writerside: Writerside has been discontinued by Jetbrains and is not receiving updates. It will be removed in NixOS 26.05."

It feels odd to introduce a warning that states something will be removed in _the same_ Nixpkgs version we're currently using/developing.

Especially when thinking of this from the perspective of "we add these warnings to this release, so that stable users will see them"; if you plan to replace this warning with a `throw` before 26.05 is released, stable users will _never_ benefit from the warning.

Should we consider pushing the removal back to 26.11?
