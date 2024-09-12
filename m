From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Thu, 12 Sep 2024 16:47:58 +0000
Message-ID: <341215.rc1757237007@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#discussion_r1757237007
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qubes.nix b/nixos/modules/virtualisation/qubes.nix
> @@ -0,0 +1,52 @@
> [...]
> +    # Relevant for domU, dom0 uses qubes-db-dom0
> +    systemd.services.qubes-db.enable = false;
> +
> +    environment.systemPackages = [
> +      # FIXME: qrexec-policy-exec system path is hardcoded in qubes-core-qrexec.util
> +      pythonPackages.qubes-core-qrexec
> +      # FIXME: qubes-core-admin-client system path is hardcoded in qubes-core-admin
> +      pythonPackages.qubes-core-admin-client

Those packages (qubes-core-admin, qubes-core-admin-client) can't be merged, thus we need to deal with circular dependency somehow.
We may use PATH and add qubes-core-admin-client to the PATH of qubesd systemd service, but I don't think that will do.
