From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/papra: Improve module definition; Harden systemd service
Date: Sun, 09 Aug 2026 12:38:31 +0000
Message-ID: <550771.rc3743813023@nixpkgs.nixlore.dev>
In-Reply-To: <550771.patch.993da1330864@nixpkgs.nixlore.dev>
References: <550771@nixpkgs.nixlore.dev> <550771.patch.993da1330864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550771#discussion_r3743813023
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/papra.nix b/nixos/modules/services/web-apps/papra.nix
> @@ -85,7 +101,31 @@ in
> [...]
> +        ProtectHostname = true;
> +        ProtectProc = "invisible";
> +
> +        RestrictAddressFamilies = [
> +          "AF_UNIX"
> +          "AF_INET"
> +          "AF_INET6"
> +        ];

Please test this before approving. I _think_ this is relaxed enough so that most users won't even notice the change, but I might be missing something.
This results in a `3.8 OK 🙂` score in `systemd-analyze security papra`
