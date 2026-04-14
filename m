From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: use vhost-device-vsock for SSH backdoor
Date: Tue, 14 Apr 2026 07:57:35 +0000
Message-ID: <453305.rc3077941454@nixpkgs.nixlore.dev>
In-Reply-To: <453305.patch.1987c483d8ee@nixpkgs.nixlore.dev>
References: <453305@nixpkgs.nixlore.dev> <453305.patch.1987c483d8ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453305#discussion_r3077941454
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/ssh-backdoor.nix b/nixos/tests/nixos-test-driver/ssh-backdoor.nix
> @@ -0,0 +1,41 @@
> [...]
> +          [
> +            "${lib.getExe pkgs.openssh}",
> +            "-vvv",
> +            f"vsock-mux/{host_socket}",
> +            "-o",
> +            "User=root",
> +            "-F",
> +            # FIXME not needed anymore with systemd 258

it sounds like we could remove this now, is that true?
