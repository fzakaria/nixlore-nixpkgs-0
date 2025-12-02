From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: support bzip2, lz4 and zstd compression formats
Date: Tue, 02 Dec 2025 22:00:01 +0000
Message-ID: <466666.rc2582913477@nixpkgs.nixlore.dev>
In-Reply-To: <466666.patch.88feed68a57c@nixpkgs.nixlore.dev>
References: <466666@nixpkgs.nixlore.dev> <466666.patch.88feed68a57c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466666#discussion_r2582913477
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
> @@ -11,78 +11,97 @@ let
> [...]
> +          name = "bin/qemu-bridge-helper";
> +          path = "${qemu_kvm}/libexec/qemu-bridge-helper";
> +        }
> +        {
> +          name = "bin/vhost-user-gpu";
> +          path = "${qemu_kvm}/libexec/vhost-user-gpu";
> +        }
> +      ])

```suggestion
      (linkFarm "incus-qemu-libexec" [
        {
          name = "bin";
          path = "${qemu_kvm}/libexec";
        }
      ])
```

I haven't tested this, but I think it will work. Thoughts? If you're ok with this, please do the same to the zfs one below.
