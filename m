From: "telotortium" <telotortium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anki-sync-server: Use hashed passwords for user accounts
Date: Wed, 15 Jul 2026 00:36:46 +0000
Message-ID: <519214.rc3583623636@nixpkgs.nixlore.dev>
In-Reply-To: <519214.patch.8203a6274885@nixpkgs.nixlore.dev>
References: <519214@nixpkgs.nixlore.dev> <519214.patch.8203a6274885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519214#discussion_r3583623636
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/anki-sync-server.nix b/nixos/modules/services/misc/anki-sync-server.nix
> @@ -122,6 +122,7 @@ in
>          SYNC_BASE = cfg.baseDirectory;
>          SYNC_HOST = specEscape cfg.address;
>          SYNC_PORT = toString cfg.port;
> +        PASSWORDS_HASHED = lib.mkIf (lib.versionAtLeast config.system.stateVersion "26.11") "1";
>        };

This currently breaks `nixosTests.anki-sync-server`. At this PR's base, `.version` is `26.11`, and an unset `system.stateVersion` defaults to the current NixOS release. The test does not set `stateVersion`, so the server will now expect hashes while both test users still provide plaintext passwords; the existing `sync_login()` calls will fail.

Please update the test to cover both the pre-26.11 plaintext path and the 26.11 hashed-password path. #531729 contains a useful starting point for this coverage.

AI-assisted disclosure: this review comment was prepared with Codex (GPT-5.6) and posted at the request of the reviewer, in line with the Nixpkgs Automation/AI policy.
