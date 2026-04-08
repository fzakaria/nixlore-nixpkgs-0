From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos: allow core modules to be evaluated more independently.
Date: Wed, 08 Apr 2026 13:45:57 +0000
Message-ID: <507676.rc3051756154@nixpkgs.nixlore.dev>
In-Reply-To: <507676.rc3051266276@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev> <507676.rc3051266276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676#discussion_r3051756154
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/getty.nix b/nixos/modules/services/ttys/getty.nix
> @@ -136,7 +136,7 @@ in
>      # nixos.label would not rebuild manual pages
>      services.getty.greetingLine = mkDefault ''<<< Welcome to ${config.system.nixos.distroName} ${config.system.nixos.label} (\m) - \l >>>'';
>      services.getty.helpLine = mkIf (
> -      config.documentation.nixos.enable && config.documentation.doc.enable
> +      (config.documentation.nixos.enable or false) && (config.documentation.doc.enable or false)

This is about whether the documentation should be advertised inside the getty helpline, which in my view is intrinsically bound to getty and so at the right place here.

But in any way, by PR doesn't change anything about its location, so I don't see how it's location is relevant to this review specifically?

(If you say "should", a rationale would make it easier to understand *why* you think so)
