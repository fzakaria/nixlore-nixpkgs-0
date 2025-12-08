From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-utils: add unpackVsixSetupHook
Date: Mon, 08 Dec 2025 16:36:52 +0000
Message-ID: <464215.rc2599317103@nixpkgs.nixlore.dev>
In-Reply-To: <464215.patch.e24a734076ea@nixpkgs.nixlore.dev>
References: <464215@nixpkgs.nixlore.dev> <464215.patch.e24a734076ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464215#discussion_r2599317103
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
> @@ -6,10 +6,40 @@
> [...]
> +              # UTF-8 locale is needed for unzip on glibc to handle UTF-8 symbols:
> +              #   https://github.com/NixOS/nixpkgs/issues/176225#issuecomment-1146617263
> +              # Otherwise unzip unpacks escaped file names as if '-U' options was in effect.
> +              #
> +              # Pick en_US.UTF-8 as most possible to be present on glibc, musl and darwin.
> +              LANG=en_US.UTF-8 @unzip@ -qq "$curSrc"
> +          }
> +        ''

I would recommend making this a separate file.
