From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/grub: add test cases
Date: Sun, 19 Jul 2026 09:58:59 +0000
Message-ID: <542581.rc3610334746@nixpkgs.nixlore.dev>
In-Reply-To: <542581.patch.889571cf9731@nixpkgs.nixlore.dev>
References: <542581@nixpkgs.nixlore.dev> <542581.patch.889571cf9731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542581#discussion_r3610334746
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/grub/hashed-password.nix b/nixos/tests/grub/hashed-password.nix
> @@ -0,0 +1,74 @@
> [...]
> +    in
> +    {
> +      virtualisation.useBootLoader = true;
> +
> +      boot.loader.timeout = null;
> +      boot.loader.grub = {
> +        enable = true;
> +        users.bob.hashedPassword = mkGrubPbkdf2Hash "bobsecret";

This is an [import from derivation](https://releases.nixos.org/nix/nix-2.22.3/manual/language/import-from-derivation.html) (IFD), it's not allowed in Nixpkgs. You can use `hashedPasswordFile` to avoid reading the file.

```suggestion
        password:
        toString (
          pkgs.runCommandLocal "grub-pbkdf2-hash" { nativeBuildInputs = [ pkgs.grub2 ]; } ''
            printf "%s\n%s\n" "${password}" "${password}" | grub-mkpasswd-pbkdf2 | grep -o 'grub\.pbkdf2\.[^[:space:]]*' > $out
          ''
        );
    in
    {
      virtualisation.useBootLoader = true;

      boot.loader.timeout = null;
      boot.loader.grub = {
        enable = true;
        users.bob.hashedPasswordFile = mkGrubPbkdf2Hash "bobsecret";
```
