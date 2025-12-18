From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peerbanhelper: init at 9.2.3, add nixos module
Date: Thu, 18 Dec 2025 09:24:03 +0000
Message-ID: <471934.rc2630249809@nixpkgs.nixlore.dev>
In-Reply-To: <471934.patch.c3315d634fd2@nixpkgs.nixlore.dev>
References: <471934@nixpkgs.nixlore.dev> <471934.patch.c3315d634fd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471934#discussion_r2630249809
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peerbanhelper/package.nix b/pkgs/by-name/pe/peerbanhelper/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +  version = "9.2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "PBH-BTN";
> +    repo = "PeerBanHelper";
> +    rev = "v${version}";
> +    hash = "sha256-zVV7d7NAmECyZr7Pner2bRWwtDxZDs6EJ6VjTmXVSsA=";
> +    leaveDotGit = true;

Setting leaveDotGit to true should typically be avoided unless there's a specific build-time requirement for git metadata. This increases the size of the source derivation and can cause issues with reproducibility. If git metadata is needed for build information, consider using alternative approaches like passing version information through build flags.
```suggestion

```
