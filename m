From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] folo: 0.6.3 -> 1.10.0; add nix-update-script
Date: Sun, 28 Jun 2026 19:34:56 +0000
Message-ID: <442838.rc3488425005@nixpkgs.nixlore.dev>
In-Reply-To: <442838.patch.809e1fe00714@nixpkgs.nixlore.dev>
References: <442838@nixpkgs.nixlore.dev> <442838.patch.809e1fe00714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442838#discussion_r3488425005
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/folo/package.nix b/pkgs/by-name/fo/folo/package.nix
> @@ -109,24 +115,34 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version-regex"
> +      "^desktop/v([0-9]+\\.[0-9]+\\.[0-9]+)$"
> +    ];
> +  };

The update script didn't work for me, I'm not sure why it doesn't include the desktop prefix. I used `nix-shell maintainers/scripts/update.nix --argstr package folo` and got this:

```console
trying https://github.com/RSSNext/Folo/archive/refs/tags/v1.10.0.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
  0      0   0      0   0      0      0      0           00:01              0
  0      0   0      0   0      0      0      0           00:15              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.
  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.
  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.
  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
error: cannot download source from any mirror
```
