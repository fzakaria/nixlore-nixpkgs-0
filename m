From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alice-tools: move to by-name, modernize
Date: Tue, 30 Dec 2025 12:23:55 +0000
Message-ID: <474910.rc2652897903@nixpkgs.nixlore.dev>
In-Reply-To: <474910.rc2651097923@nixpkgs.nixlore.dev>
References: <474910@nixpkgs.nixlore.dev> <474910.rc2651097923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474910#discussion_r2652897903
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alice-tools/package.nix b/pkgs/by-name/al/alice-tools/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = "--version";
> +  doInstallCheck = true;

> says it's highly recommended to use `versionCheckHook` when there is no checkphase.

Then I disagree with that guidance. Overriding the package to a non-release may result in disagreements about the version. We use `<last version>-unstable-<YYYY>-<MM>-<DD>`, while upstreams may use *whatever* - the prospected next version, last version + git rev, "dev". I don't see the point in *always* enforcing this when building a derivation. Hence, I'd prefer this to be just a `passthru.tests` entry.

Edit: See https://github.com/NixOS/nixpkgs/pull/327517 and https://github.com/NixOS/nixpkgs/pull/344321 for prior discussions on this.

> I don't see why a program would offer a `--version` flag and fail to keep it up to date.

Extending this to mean "Why would they expose the version in any way and fail to keep it up to date":

- human error
  https://gitlab.com/ubports/development/core/lib-cpp/dbus-cpp/-/issues/9
- low importance
  https://gitlab.com/ubports/development/apps/lomiri-clock-app/-/merge_requests/217
