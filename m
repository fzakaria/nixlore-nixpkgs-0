From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/grub: add test cases
Date: Sun, 19 Jul 2026 12:06:33 +0000
Message-ID: <542581.rc3610514082@nixpkgs.nixlore.dev>
In-Reply-To: <542581.patch.36a72f6f004f@nixpkgs.nixlore.dev>
References: <542581@nixpkgs.nixlore.dev> <542581.patch.36a72f6f004f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542581#discussion_r3610514082
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -1508,6 +1507,51 @@ in
> [...]
> +      target.wait_for_text("Enter passphrase for")
> +      # GRUB's EFI keyboard input appears to drop characters when typed at the
> +      # default speed (producing an "Invalid passphrase" error), so type slowly.
> +      target.send_chars("supersecret\n", 0.2)
> +    '';
> +  };
> +
> +  grubCryptodisk = makeInstallerTest "grubCryptodisk" {

Add a comment here to explain what this does.
