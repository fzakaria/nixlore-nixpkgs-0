From: "vacy" <vacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.nextcloud.notify_push: push server can't connect to the Nextcloud server
Date: Mon, 16 Mar 2026 09:52:52 +0000
Message-ID: <500282.c4066437063@nixpkgs.nixlore.dev>
In-Reply-To: <500282@nixpkgs.nixlore.dev>
References: <500282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500282#issuecomment-4066437063
X-GitHub-Login: vacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You've an automatic update on your nextcloud apps enabled, it updated notify_push to 1.3.1 which differs to the one available in nixpkgs.

you can revert that by removing the app from your nextcloud and rebuild your nixos config, it'll pull 1.3.0 again.

$ nextcloud-occ app:remove notify_push
$ nixos-rebuild
