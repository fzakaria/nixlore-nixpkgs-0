From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Sat, 14 Nov 2026 01:29:20 +0000
Message-ID: <552103.rc4570569002@nixpkgs.nixlore.dev>
In-Reply-To: <552103.rc4557867953@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.rc4557867953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4570569002
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/stalwart.md b/nixos/modules/services/mail/stalwart/stalwart.md
> @@ -0,0 +1,235 @@
> [...]
> +              ];
> +            };
> +          };
> +        };
> +      };
> +    };
> +  networking.firewall.allowedTCPPorts = [
> +    8080

the HTTP listeners serve the public JMAP API in addition to the webui, which is just a frontend for that API, and is bound by the same secure authentication. it's the admin UI for authorized users *and* a self-serve portal for users to manage their own accounts. it's suggested that you keep it accessible for JMAP usage and self-serve portal (it's notably hard to only use smtp/imap when you cant make an app password because the webui is inaccessible)

examples of instances with exposed HTTP listeners: https://ship.dolls.today/ https://mail.stalw.art
