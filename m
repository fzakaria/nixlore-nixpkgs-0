From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immich: plugin wasmPath persists a Nix store path in the DB, breaking immich-core after upgrade
Date: Mon, 15 Jun 2026 23:32:55 +0000
Message-ID: <524881.c4713374908@nixpkgs.nixlore.dev>
In-Reply-To: <524881@nixpkgs.nixlore.dev>
References: <524881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524881#issuecomment-4713374908
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a peek at the v3.0.0-rc.0 source code and it appears the database no longer has a `wasmPath` column, but rather a `wasmBytes`. I think we might not need to do anything on our side, it seems the sha256 checksum is used now to check if the plugin is up-to-date: https://github.com/immich-app/immich/blob/v3.0.0-rc.0/server/src/services/workflow-execution.service.ts#L186-L192

For comparison, the previous logic checked the version of the plugin only: https://github.com/immich-app/immich/blob/v2.7.5/server/src/services/plugin.service.ts#L120-L123

We can leave this open and check again once we update to v3.0.0.
