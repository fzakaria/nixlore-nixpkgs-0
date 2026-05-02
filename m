From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.django-mdeditor: drop
Date: Sat, 02 May 2026 19:13:40 +0000
Message-ID: <515503.rc3177097418@nixpkgs.nixlore.dev>
In-Reply-To: <515503.patch.8ab8c75c394c@nixpkgs.nixlore.dev>
References: <515503@nixpkgs.nixlore.dev> <515503.patch.8ab8c75c394c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515503#discussion_r3177097418
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -154,6 +154,7 @@ mapAliases {
>    django-crispy-bootstrap4 = crispy-bootstrap4; # added 2025-06-11
>    django-crispy-bootstrap5 = crispy-bootstrap5; # added 2025-06-11
>    django-cryptography = throw "'django-cryptography' has been removed as it was unmaintained upstream"; # Added 2026-03-22
> +  django-mdeditor = throw "'django-mdeditor' has been removed as the upstream repository has severe security issues."; # Converted to throw 2026-05-02

```suggestion
  django-mdeditor = throw "'django-mdeditor' has been removed as it was unmaintained upstream and the latest release was vulnerable"; # Added 2026-05-02
```

Nit: Maybe this wording is a bit better given that at least a fix for the missing auth check was merged upstream (https://github.com/pylixm/django-mdeditor/pull/185).

However I'm not seeing any file name sanitization being introduced in that PR... I'm definitely looking forward to dropping this.

(Also "Added" because there was no alias for this package before.)
