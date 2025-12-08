From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptables: add tests
Date: Mon, 08 Dec 2025 14:08:56 +0000
Message-ID: <467255.rc2598783547@nixpkgs.nixlore.dev>
In-Reply-To: <467255.patch.4c2d69e36aad@nixpkgs.nixlore.dev>
References: <467255@nixpkgs.nixlore.dev> <467255.patch.4c2d69e36aad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467255#discussion_r2598783547
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iptables/default.nix b/pkgs/os-specific/linux/iptables/default.nix
> @@ -86,6 +101,62 @@ stdenv.mkDerivation rec {
> [...]
> +        # Save some resources by not installing anything
> +        outputs = [ "out" ];
> +        postCheck = ''
> +          touch "$out"
> +        '';
> +
> +        dontInstall = true;
> +        dontFixup = true;

```suggestion
        dontFixup = true;
        
        # Test fails on aarch64-linux, related to SELinux:
        # ./extensions/libxt_SECMARK.t: ERROR: line 3 (cannot load: iptables -A INPUT -t security -j SECMARK --selctx system_u:object_r:firewalld_exec_t:s0)
        meta.platforms = [ "x86_64-linux" ];
```

(this overrides meta, but this is just a test so whatever)
