From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Fri, 10 Apr 2026 15:55:35 +0000
Message-ID: <500271.rc3065351436@nixpkgs.nixlore.dev>
In-Reply-To: <500271.patch.400aecc29b90@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.patch.400aecc29b90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r3065351436
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -782,38 +1100,104 @@ in
> [...]
> +      there is a newer version available in Nixpkgs (Dovecot 2.4).
> +      Check https://doc.dovecot.org/latest/installation/upgrade/2.3-to-2.4.html
> +      before upgrading.
> +    '';
>  
>      assertions = [
> +      {
> +        assertion = !isPre24 -> cfg.settings.dovecot_config_version or null != null;

```suggestion
        assertion = isPre24 || cfg.settings.dovecot_config_version != null;
```

Same outcome, but instead of an implication this presents a condition for both versions. This is simpler to read and understand, at least to me.
