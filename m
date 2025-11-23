From: "gesperon" <gesperon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.keeper-pam-webrtc-rs: init at 1.1.6
Date: Sun, 23 Nov 2025 15:03:53 +0000
Message-ID: <460390.rc2554136500@nixpkgs.nixlore.dev>
In-Reply-To: <460390.rc2554109100@nixpkgs.nixlore.dev>
References: <460390@nixpkgs.nixlore.dev> <460390.rc2554109100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460390#discussion_r2554136500
X-GitHub-Login: gesperon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keeper_pam_webrtc_rs/default.nix b/pkgs/development/python-modules/keeper_pam_webrtc_rs/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  enabledTestPaths = [
> +    "tests/"
> +  ];
> +
> +  doCheck = false; # Tests fails with: ModuleNotFoundError: No module named 'test_utils'

Solved by:

```
  preCheck = ''
    # Or fails with: ModuleNotFoundError: No module named 'test_utils'
    cd tests
  '';
```
