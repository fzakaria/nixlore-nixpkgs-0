From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Thu, 23 Oct 2025 19:34:04 +0000
Message-ID: <440052.rc2456953465@nixpkgs.nixlore.dev>
In-Reply-To: <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2456953465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concourse/update-script.nix b/pkgs/by-name/co/concourse/update-script.nix
> @@ -0,0 +1,43 @@
> [...]
> +  elm2nix,
> +  nixfmt,
> +  writeShellScript,
> +  jq,
> +}:
> +
> +writeShellScript "update-concourse" ''
> +  set -eu -o pipefail

```suggestion
  set -eu -o pipefail
  export PATH=${lib.makeBinPath [ jq nix-update elm2nix nixfmt ]}:$PATH
```
