From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: support multiple instances
Date: Tue, 04 Aug 2026 03:57:23 +0000
Message-ID: <548831.c5174429180@nixpkgs.nixlore.dev>
In-Reply-To: <548831@nixpkgs.nixlore.dev>
References: <548831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548831#issuecomment-5174429180
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, just stage the nextcloud(s) into separate container [simple example with native reverse proxy](https://github.com/paepckehh/nixos/blob/main/server/all/nextcloud.nix). Because of the shared nix-store - every instance adds only a few kb on-disk overhead and via shared localhost interface binding zero network overhead.

Beside of that: Nextcloud is an unfixable php security runtime nightmare, do no run it naked on a base system anyhow without modern application layer firewall reverse proxy in front. 

The native NixOS instancing would lead to a lot of internal dependencies and operative issues for the a shared base os db/httpd/php sharing.
