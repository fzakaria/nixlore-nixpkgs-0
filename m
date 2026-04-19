From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/google-chrome: system-wide module
Date: Sun, 19 Apr 2026 10:13:23 +0000
Message-ID: <493396.rc3106665024@nixpkgs.nixlore.dev>
In-Reply-To: <493396.rc2842904687@nixpkgs.nixlore.dev>
References: <493396@nixpkgs.nixlore.dev> <493396.rc2842904687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493396#discussion_r3106665024
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/google-chrome.nix b/nixos/modules/programs/google-chrome.nix
> @@ -0,0 +1,62 @@
> [...]
> +    policies = lib.mkOption {
> +      type = lib.types.attrs;
> +      default = { };
> +      example = {
> +        HomepageLocation = "https://nixos.org";
> +        PasswordManagerEnabled = false;
> +      };
> +      description = "Chrome enterprise policies written to managed policies JSON.";

We shouldn't need to, since we're natively providing a way to configure policies, the specified 'type' should be enough to indicate the user that they can use native nix syntax to configure policies. Example is well-understandable as well.
