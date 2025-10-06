From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordvpn: init at 4.2.0 (package only)
Date: Mon, 06 Oct 2025 18:00:17 +0000
Message-ID: <439308.rc2407735560@nixpkgs.nixlore.dev>
In-Reply-To: <439308.rc2328752460@nixpkgs.nixlore.dev>
References: <439308@nixpkgs.nixlore.dev> <439308.rc2328752460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439308#discussion_r2407735560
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

I had forgotten to prepend `old.patches` :weary: 
```
 (old.patches or [ ])
          ++
```
It appears to work as expected now.
