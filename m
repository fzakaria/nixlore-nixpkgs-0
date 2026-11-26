From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add ECH options and config gen support
Date: Thu, 26 Nov 2026 17:47:47 +0000
Message-ID: <573085.c7199663978@nixpkgs.nixlore.dev>
In-Reply-To: <573085@nixpkgs.nixlore.dev>
References: <573085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573085#issuecomment-7199663978
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is simple to copy DKIM keys in nixos-mailserver because the generator outputs the correct format row zonefiles. I tried extracting the ECHCONFIG in a structured way, but openssl had no good way to do that.

Nginx does apparently support multiple `ssl_ech_file` entries to support rotation per https://community.nginx.org/t/clarify-ssl-ech-file-ordering-first-file-affects-ech-retry-configs/9087. Very unfortunate to notice that late, but this means we should redesign the module interface accordingly.
