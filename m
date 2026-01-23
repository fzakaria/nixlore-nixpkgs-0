From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Fri, 23 Jan 2026 08:59:18 +0000
Message-ID: <481927.rc2720309170@nixpkgs.nixlore.dev>
In-Reply-To: <481927.patch.364039cf2804@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.patch.364039cf2804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2720309170
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pdfding.nix b/nixos/modules/services/web-apps/pdfding.nix
> @@ -0,0 +1,484 @@
> [...]
> +          When enabled, administrators can create per-user directories like /var/lib/pdfding/consume/<user_id>
> +          with permissions allowing the pdfding user to read and write.
> +          PDFs placed in these directories are automatically imported into user accounts.
> +
> +          PDFs are imported periodically via cronjob and successfully imported files
> +          are automatically deleted from the consume directory.
> +        '';
> +      };

In the toplevel enable, we're overriding the `mkEnableOption` result:

```
mkEnableOption "PdfDing service" // {
      description = ''
```

But here we're using `mkOption`. Both approaches are fine, but I'd pick one of them and be consistent across the whole module.
