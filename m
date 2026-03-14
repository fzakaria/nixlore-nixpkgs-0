From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmscon: 9.3.1 -> 9.3.2, nixos/kmscon: run agetty under kmscon
Date: Sat, 14 Mar 2026 02:38:53 +0000
Message-ID: <489469.rc2934536968@nixpkgs.nixlore.dev>
In-Reply-To: <489469.patch.be703cf473ba@nixpkgs.nixlore.dev>
References: <489469@nixpkgs.nixlore.dev> <489469.patch.be703cf473ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489469#discussion_r2934536968
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/getty.nix b/nixos/modules/services/ttys/getty.nix
> @@ -132,6 +132,12 @@ in
>    ###### implementation
>  
>    config = mkIf config.console.enable {
> +    assertions = [
> +      {
> +        assertion = !(cfg.autologinUser != null && cfg.loginOptions != null);

This is cleaner based on the message.

```suggestion
        assertion = cfg.loginOptions != null -> cfg.autologinUser == null;
```
