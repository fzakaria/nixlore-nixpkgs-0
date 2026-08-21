From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Fri, 21 Aug 2026 13:27:54 +0000
Message-ID: <547171.rc3830551513@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3821143332@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3821143332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3830551513
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/generate.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/generate.py
> @@ -0,0 +1,153 @@
> [...]
> +                            binary,
> +                        ],
> +                        capture_output=not args.verbose,
> +                        check=True,
> +                        text=True,
> +                    )
> +            except subprocess.CalledProcessError as e:
> +                raise SecretsError(f"Error generating '{entry}': {e.stderr}")

Yes, this is a known issue we discussed in the meetings before even starting the implementation. We decided there's not much we can do about it without introducing a lot of complexity. 

If you have any clean solutions (i.e. some additional hooks the backends should be provided for this), then something could be worked out.
