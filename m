From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nh: 4.4.2 -> 4.5.0
Date: Thu, 12 Nov 2026 13:35:46 +0000
Message-ID: <578415.rc4551124890@nixpkgs.nixlore.dev>
In-Reply-To: <578415.rc4378561351@nixpkgs.nixlore.dev>
References: <578415@nixpkgs.nixlore.dev> <578415.rc4378561351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578415#discussion_r4551124890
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

If I understand that option correctly it ensures that they don't become accessible in the closure. A package will still build and keep those entries, though (also it's a NixOS only option).
```bash
$ man nh
No manual entry for nh

$ ls /nix/store/9a8w5fn534c3vw4jz6m1r7fgashl42wj-nh-unwrapped-4.4.2/share/
bash-completion  fish  man  nushell  zsh
```
With a toggle, we shouldn't even have the files to begin with. I would be completely fine with `nh` defaulting to installing manpages while giving the option to alter it, as a fair number of nixpkgs entries do.
