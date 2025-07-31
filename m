From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] open-vm-tools: fix dlopen path to libguestStoreClient.so.0, fix vm-support script
Date: Thu, 31 Jul 2025 17:37:11 +0000
Message-ID: <429110.rc2246002775@nixpkgs.nixlore.dev>
In-Reply-To: <429110.patch.f8218b54bda7@nixpkgs.nixlore.dev>
References: <429110@nixpkgs.nixlore.dev> <429110.patch.f8218b54bda7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429110#discussion_r2246002775
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-vm-tools/package.nix b/pkgs/by-name/op/open-vm-tools/package.nix
> @@ -107,30 +108,44 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      --replace-fail "confdir = /etc/vmware-tools" "confdir = ''${prefix}/etc/vmware-tools" \
> +      --replace-fail "/usr/bin" "''${prefix}/bin"
> +    substituteInPlace services/vmtoolsd/Makefile.am \
> +      --replace-fail "etc/vmware-tools" "''${prefix}/etc/vmware-tools" \
> +      --replace-fail "\$(PAM_PREFIX)" "''${prefix}/\$(PAM_PREFIX)"
> +    substituteInPlace vgauth/service/Makefile.am \
> +      --replace-fail "/etc/vmware-tools/vgauth/schemas" "''${prefix}/etc/vmware-tools/vgauth/schemas" \
> +      --replace-fail "\$(DESTDIR)/etc/vmware-tools/vgauth.conf" "''${prefix}/etc/vmware-tools/vgauth.conf"

These are great!
