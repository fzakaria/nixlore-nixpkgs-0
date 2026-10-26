From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nh: 4.4.2 -> 4.5.0
Date: Mon, 26 Oct 2026 14:40:39 +0000
Message-ID: <578415.rc4378561351@nixpkgs.nixlore.dev>
In-Reply-To: <578415.patch.b375382a1fa1@nixpkgs.nixlore.dev>
References: <578415@nixpkgs.nixlore.dev> <578415.patch.b375382a1fa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578415#discussion_r4378561351
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
> @@ -1,46 +1,134 @@
> [...]
> +  rustPlatform,
> +  installShellFiles,
> +  sqlite,
> +  fetchFromGitHub,
> +  nix-update-script,
> +  buildPackages,
> +  sudo,
> +  versionCheckHook,

```suggestion
  versionCheckHook,
  installExtras ? true,
```
While it's a draft, I would like to suggest options to (not) run installation of manpages + shell completions. While we can just do `doCheck = false`, the same won't work for the steps in installation phase (AFAIK disabling `doInstallCheck` does not prevent `postInstall` from running). Thus, having `installExtras` would be nice as an option.
