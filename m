From: "metakunt" <metakunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lore, nixos/loreserver, nixosTests.loreserver: init at 0.8.4
Date: Sun, 28 Jun 2026 03:50:08 +0000
Message-ID: <532842.c4824688853@nixpkgs.nixlore.dev>
In-Reply-To: <532842@nixpkgs.nixlore.dev>
References: <532842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532842#issuecomment-4824688853
X-GitHub-Login: metakunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The biggest issue with not splitting is build time for people who don't/can't use the cache; as the `loreserver` build pulls in massive build-time dependencies like S3 client/dynamodb etc, and the other way for the client, building both client + server together is counter productive when most people only need one or the other (server to host a Lore instance on headless machine, and client/cli to connect to it from another host)

Agreed, you rarely need both. I mean if you keep both lore-client and lore-server at least I'd have some boolean option like useClient and useServer that copies the respective binary to the binary path.


If you want to keep one package I'd suggest useClient to be true by default and the server be false by default, Then you can enable the server in the service only. That way users like myself would only pull the client and server users would be using the service config.
