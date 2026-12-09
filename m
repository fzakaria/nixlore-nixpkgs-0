From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Wed, 09 Dec 2026 03:29:50 +0000
Message-ID: <552103.rc4851219908@nixpkgs.nixlore.dev>
In-Reply-To: <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4851219908
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/stalwart.md b/nixos/modules/services/mail/stalwart/stalwart.md
> @@ -0,0 +1,252 @@
> [...]
> +{
> +  services.stalwart.provision =
> +    let
> +      variant = type: value: { "@type" = type; } // value;
> +    in
> +    {
> +      enable = true;
> +      urls = [ "http://127.0.0.1:8080/" ];

Eval doesn't currently fail if you omit this attribute and the provisioning script will then busy loop forever since it just executes the outer `while ::; do … done` loop without ever doing the `sleep 0.25` or terminating. This should be mandatory aka be undefined unless set by the user and thus cause an eval errur.
