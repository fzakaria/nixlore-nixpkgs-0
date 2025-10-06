From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librespeed: init
Date: Mon, 06 Oct 2025 01:09:09 +0000
Message-ID: <448889.rc2404767418@nixpkgs.nixlore.dev>
In-Reply-To: <448889.patch.b17ca19e8fc1@nixpkgs.nixlore.dev>
References: <448889@nixpkgs.nixlore.dev> <448889.patch.b17ca19e8fc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448889#discussion_r2404767418
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librespeed.nix b/nixos/modules/services/web-apps/librespeed.nix
> @@ -0,0 +1,452 @@
> [...]
> +          ]}
> +          }
> +        '';
> +      }
> +      ''
> +        cp -r ${pkgs.librespeed-rust}/assets $out
> +        chmod 666 $out/servers_list.js
> +        cat >$out/servers_list.js <<<"$serversList"

```suggestion
        '';
        passAsFile = [ "serversList" ];
      }
      ''
        cp -r ${pkgs.librespeed-rust}/assets $out
        install -m666 "$serversListPath" "$out"/servers_list.js
```
