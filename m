From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.2.9 -> 1.2.13
Date: Thu, 26 Feb 2026 03:33:07 +0000
Message-ID: <493990.c3963754849@nixpkgs.nixlore.dev>
In-Reply-To: <493990@nixpkgs.nixlore.dev>
References: <493990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493990#issuecomment-3963754849
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no issues on `aarch64-darwin`. Did you try to restart, or check the logs? `opencode` tries to fetch stuff when first launched.

Log from the PRs' new version
```
2026-02-26T03:27:54.744742Z  INFO opencode_lib: Initializing app
2026-02-26T03:27:54.745227Z  INFO opencode_lib: Main and loading windows created
2026-02-26T03:27:54.745315Z  INFO opencode_lib::cli: No CLI installation found, skipping sync
2026-02-26T03:27:54.745490Z  INFO opencode_lib: Setting up server connection
2026-02-26T03:38:33.744803Z  INFO opencode_lib: Received Exit
2026-02-26T03:38:33.744830Z  INFO opencode_lib: Server state missing
```
it was stuck after `INFO opencode_lib: Setting up server connection`


While the previous version (`v1.2.9`) worked fine -
```
2026-02-26T03:28:35.987513Z  INFO opencode_lib: Initializing app
2026-02-26T03:28:35.987980Z  INFO opencode_lib: Main and loading windows created
2026-02-26T03:28:35.988034Z  INFO opencode_lib::cli: No CLI installation found, skipping sync
2026-02-26T03:28:35.988236Z  INFO opencode_lib: Setting up server connection
2026-02-26T03:28:47.208892Z  INFO opencode_lib: Attempting server connection custom_url=None
2026-02-26T03:28:47.209248Z  INFO opencode_lib: Spawning new local server
2026-02-26T03:28:47.209267Z  INFO opencode_lib::cli: Spawning sidecar port=36323
2026-02-26T03:28:47.209662Z  INFO opencode_lib: Server connection setup
2026-02-26T03:28:47.209675Z  INFO opencode_lib: server connection started
2026-02-26T03:28:48.536788Z  INFO sidecar: opencode_lib::cli: opencode server listening on http://127.0.0.1:36323
2026-02-26T03:28:48.641490Z  INFO opencode_lib::server: Server ready elapsed=1.431791682s
2026-02-26T03:28:48.641521Z  INFO opencode_lib: CLI health check OK
2026-02-26T03:28:48.641537Z  INFO opencode_lib: Loading task finished
2026-02-26T03:28:48.641549Z  INFO opencode_lib: Loading done, completing initialisation
```
