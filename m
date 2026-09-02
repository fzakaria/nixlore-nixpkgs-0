From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: built-in `xref` package shadowed by elpa package dependencies
Date: Wed, 02 Sep 2026 12:07:30 +0000
Message-ID: <558430.c5509265690@nixpkgs.nixlore.dev>
In-Reply-To: <558430@nixpkgs.nixlore.dev>
References: <558430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558430#issuecomment-5509265690
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For packages that are both available in Emacs proper and in GNU ELPA, it is tricky to choose where you want to get it from.  #483425 is another issue caused by this.

---

For this specific issue, you can fix this locally with override:

```nix
  myEmacs = (pkgs.emacs.pkgs.overrideScope (final: prev: {
    xref = null; # Use builtin xref

    # xref = prev.elpaDevelPackages.xref; # Use GNU-devel ELPA xref
  })).withPackages (epkgs: [ epkgs.project ]);
```

---

(BTW, feel free to ping @NixOS/emacs for Emacs-related issue.)
