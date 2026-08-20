From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Thu, 20 Aug 2026 11:15:36 +0000
Message-ID: <547171.rc3821015145@nixpkgs.nixlore.dev>
In-Reply-To: <547171.patch.15105385bc2e@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.patch.15105385bc2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3821015145
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/generate.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/generate.py
> @@ -0,0 +1,153 @@
> [...]
> +                        capture_output=not args.verbose,
> +                        check=True,
> +                        text=True,
> +                    )
> +                else:
> +                    subprocess.run(
> +                        [
> +                            "bwrap",

bubblewrap requires `usernamespaces` to be enabled in the kernel, some kernels disable this out of security concerns (ubuntu for example). Currently the code would hard-crash without a propper failure message, the same goes for macOS . Instead bubblewrap should be probed first, if it works at all. if simple bwrap invocation fails, throw a nice error message.
