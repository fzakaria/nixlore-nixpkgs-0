From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/forgejo: remove gitea-actions-runner compatibility test
Date: Fri, 16 Oct 2026 12:46:24 +0000
Message-ID: <574596.rc4294795008@nixpkgs.nixlore.dev>
In-Reply-To: <574596.patch.a2fe0aafd373@nixpkgs.nixlore.dev>
References: <574596@nixpkgs.nixlore.dev> <574596.patch.a2fe0aafd373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574596#discussion_r4294795008
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/forgejo.nix b/nixos/tests/forgejo.nix

This made the flow of the test weird, because it did not fully remove the bits that were introduced to support and test two runner implementations.

The runner executes two workflows now, but we only monitor (`poll_workflow_action_status`) the second workflow (`id`/`index` = 1).

https://github.com/user-attachments/assets/94194df9-8d70-4ef3-9d9f-78bd107cd86d

This really could have used a partial revert of ~~117a1a6a2cbfec20f16c997f48b0abd277477429~~.

Edit: Sorry, I meant 61124922a9e87a977617e40939713309d4ff9c07.
