From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: add libsecretSupport wrapper option
Date: Sat, 17 Oct 2026 17:44:34 +0000
Message-ID: <569714.rc4303783783@nixpkgs.nixlore.dev>
In-Reply-To: <569714.patch.6edd2c19a58f@nixpkgs.nixlore.dev>
References: <569714@nixpkgs.nixlore.dev> <569714.patch.6edd2c19a58f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569714#discussion_r4303783783
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -104,6 +105,9 @@ let
>        withJACK = browser.withJACK or false;
>        # PCSC-Lite daemon (services.pcscd) also must be enabled for firefox to access smartcards
>        withPCSC = cfg.smartcardSupport or false;
> +      # Loading libsecret selects Secret Service without checking for a provider
> +      # or migrating existing OS key-store secrets from the profile's NSS store.
> +      withLibsecret = cfg.libsecretSupport or false;

This library is [not used](https://github.com/mozilla-firefox/firefox/blob/d0e0fc69c10b345e8e1a83bae3d2da774970704d/security/manager/ssl/OSKeyStore.cpp#L63-L75) in non-gtk builds (darwin). Should we ignore the setting if `isDarwin`?
