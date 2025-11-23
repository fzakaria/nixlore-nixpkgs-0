From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs30-small: init at 30.2
Date: Sun, 23 Nov 2025 12:08:52 +0000
Message-ID: <460970.rc2554026626@nixpkgs.nixlore.dev>
In-Reply-To: <460970.patch.db2196874a80@nixpkgs.nixlore.dev>
References: <460970@nixpkgs.nixlore.dev> <460970.patch.db2196874a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460970#discussion_r2554026626
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix
> @@ -31,6 +31,23 @@ lib.makeScope pkgs.newScope (
> [...]
> +        {
> +          pname = "emacs-small";
> +          nativeBuildInputs = [ pkgs.pkg-config ];
> +          buildInputs = with pkgs; [
> +            gnutls
> +            libxml2
> +            ncurses
> +          ];

This breaks Emacs [on darwin][1].

This also breaks the `override` interface: users cannot add features to `emacs30-small` like `emacs30-small.override { withTreeSitter = true; }`

These align with the [ban of `overrideAttrs` in new code][2].

---

Using the following `override`, I can get the same closure as yours.

```nix
    emacs30-small = self.emacs30.override {
      withNativeCompilation = false;
      noGui = true;
      # withCsrc = false; # save 19.2 MiB
      withDbus = false;
      withGpm = false;
      withMailutils = false;
      withSelinux = false;
      withSQLite3 = false;
      withSystemd = false;
      withToolkitScrollBars = false;
      withTreeSitter = false;
      withWebP = false;
      # withSmallJaDic = true; # save 2.8 MiB
    };
```

[1]: https://github.com/NixOS/nixpkgs/blob/f512a59039f20abfdb38147830a67e3b5ec113a8/pkgs/applications/editors/emacs/make-emacs.nix#L358-L360
[2]: https://github.com/NixOS/nixpkgs/blob/f4fcd1be6c1c695a2c2933e1483f3f44ac773393/pkgs/README.md?plain=1#L525-L540
