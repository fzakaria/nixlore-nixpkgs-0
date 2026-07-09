From: "Lucernov" <Lucernov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minion: fix JavaFX NoClassDefFoundError on launch
Date: Thu, 09 Jul 2026 07:19:21 +0000
Message-ID: <539572.c4922615245@nixpkgs.nixlore.dev>
In-Reply-To: <539572@nixpkgs.nixlore.dev>
References: <539572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539572#issuecomment-4922615245
X-GitHub-Login: Lucernov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this PR. Built with NIXPKGS_ALLOW_UNFREE=1 nix build "github:NixOS/nixpkgs?ref=refs/pull/539572/head#minion" --impure. The app starts fine, no more NoClassDefFoundError: javafx/application/Application. JavaFX is correctly included (modules are in classpath).

I noticed some ConcurrentModificationException and CSS warnings in logs, but those seem to be Minion's own issues, not related to packaging. The main fix works.

Thanks!

https://github.com/user-attachments/assets/1593ac1d-d921-474f-9b9a-12d160c40052
