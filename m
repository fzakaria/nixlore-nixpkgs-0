From: "bloominstrong" <bloominstrong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] mullvad: Remove openvpn to reflect dropped upstream support
Date: Sun, 05 Apr 2026 05:39:54 +0000
Message-ID: <506778.c4188336866@nixpkgs.nixlore.dev>
In-Reply-To: <506778@nixpkgs.nixlore.dev>
References: <506778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506778#issuecomment-4188336866
X-GitHub-Login: bloominstrong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Show diff
> 
> ```diff
> @@ Commit message
>      2025.14 dropped support for openvpn:
>      https://github.com/mullvad/mullvadvpn-app/blob/04443f9622153e3ff286c7a50b9ca7a0e1c60741/CHANGELOG.md#removed
>  
> +    (cherry picked from commit defb7aac253468fd5b21506fb2128b48e4c86ae7)
> +
> +     Reason: fix build failure with openvpn backport #506535
> +
>   ## pkgs/applications/networking/mullvad/default.nix ##
>  @@
>   lib.makeScope newScope (self: {
> @@ pkgs/applications/networking/mullvad/openvpn.nix (deleted)
>  -    meta = oldAttrs.meta or { } // {
>  -      description = "OpenVPN with Mullvad-specific patches applied";
>  -      homepage = "https://github.com/mullvad/openvpn";
> --      maintainers = with lib.maintainers; [ cole-h ];
> +-      maintainers = with lib; [ maintainers.cole-h ];
>  -    };
>  -  }
>  -)
> ```
> 
> _Hint: The full diffs are also available in the [runner logs](https://github.com/NixOS/nixpkgs/actions/runs/23989290522/job/69966266619?pr=506778) with slightly better highlighting._

Diff is a change to how maintainer is declared and commit message is inline with the cherry-pick [example](https://github.com/nixos/nixpkgs/commit/5688c39af5a6c5f3d646343443683da880eaefb8), so no making changes without another review.
