From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/technitium-dns-server: set WorkingDirectory on systemd service
Date: Sat, 08 Aug 2026 12:59:07 +0000
Message-ID: <542763.rc3740709799@nixpkgs.nixlore.dev>
In-Reply-To: <542763.patch.411a1103c352@nixpkgs.nixlore.dev>
References: <542763@nixpkgs.nixlore.dev> <542763.patch.411a1103c352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542763#discussion_r3740709799
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/technitium-dns-server.nix b/nixos/modules/services/networking/technitium-dns-server.nix
> @@ -66,6 +66,7 @@ in
>  
>          StateDirectory = "technitium-dns-server";
>          LogsDirectory = "technitium";
> +        WorkingDirectory = "%S/technitium-dns-server";

In case it helps anyone review this change:

1. Upstream [sets `WorkingDirectory` as well](https://github.com/TechnitiumSoftware/DnsServer/blob/d0484b6c1e7439cdc53d67d81e9c876cda2ad756/DnsServerApp/systemd.service#L12).
1. | Specifier | Meaning | Details |
   | - | - | - |
   | "%S" | State directory root | This is either `/var/lib` (for the system manager) or the path `$XDG_STATE_HOME` resolves to (for user managers). |

   [systemd.unit(5)](https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html#Specifiers)
