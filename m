From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] gtk-engine-murrine: drop with all themes
Date: Wed, 22 Jul 2026 16:35:34 +0000
Message-ID: <544598.rc3632026153@nixpkgs.nixlore.dev>
In-Reply-To: <544598.patch.7269a8b61908@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev> <544598.patch.7269a8b61908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598#discussion_r3632026153
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -272,6 +272,7 @@ mapAliases {
>    abseil-cpp_202301 = throw "abseil-cpp_202301 has been removed as it was unused in tree"; # Added 2025-08-09
>    abseil-cpp_202501 = throw "abseil-cpp_202501 has been removed as it was unused in tree"; # Added 2025-09-15
>    acd-cli = throw "adc-cli has been removed as it was unmaintained"; # Added 2026-05-02
> +  adapta-gtk-theme = throw "adapta-gtk-theme has been removed because it depended on gtk-engine-murrine."; # Added 2026-07-22

```suggestion
  adapta-gtk-theme = throw "'adapta-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
```

etc.

This is a really minor nitpick but I would prefer to leave the user with something like this, with the complete diagnostic, rather than a "... gtk-engine-murrine, yes? so what?". AFAICT most other "because it depended on" entries do go on to say why the dep is bad, if only just "EOL"
