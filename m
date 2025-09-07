From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordvpn: init at 4.2.0 (package only)
Date: Sun, 07 Sep 2025 19:16:51 +0000
Message-ID: <439308.rc2328810157@nixpkgs.nixlore.dev>
In-Reply-To: <439308.rc2328752460@nixpkgs.nixlore.dev>
References: <439308@nixpkgs.nixlore.dev> <439308.rc2328752460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439308#discussion_r2328810157
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,174 @@
> [...]
> +            (patchPathFtn "03-tunnelblick-openvpn_xorpatch-b.diff")
> +            (patchPathFtn "04-tunnelblick-openvpn_xorpatch-c.diff")
> +            (patchPathFtn "05-tunnelblick-openvpn_xorpatch-d.diff")
> +            (patchPathFtn "06-tunnelblick-openvpn_xorpatch-e.diff")
> +          ];
> +      });
> +    })
> +  ];

I encountered a build failure similar to the one found in #439299. I managed to fix it (for now) by pinning the openvpn version:

```nix
  patchedOpenvpn = openvpn.overrideAttrs (old: {
    version = "2.6.14";
    src = fetchFromGitHub {
      owner = "OpenVPN";
      repo = "openvpn";
      tag = "v2.6.14";
      sha256 = "sha256-CCuP6/0qTbSkFaf6eAfS177rIepRUqQtVM9TMlKfV5o=";
    };
    patches =
      lib.map
        (fname: "${tunnelblickSrc}/third_party/sources/openvpn/openvpn-${old.version}/patches/${fname}")
        [
          "02-tunnelblick-openvpn_xorpatch-a.diff"
          "03-tunnelblick-openvpn_xorpatch-b.diff"
          "04-tunnelblick-openvpn_xorpatch-c.diff"
          "05-tunnelblick-openvpn_xorpatch-d.diff"
          "06-tunnelblick-openvpn_xorpatch-e.diff"
        ];
  });

```
