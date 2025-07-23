From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/meilisearch: harden
Date: Wed, 23 Jul 2025 14:55:36 +0000
Message-ID: <427768.c3109001027@nixpkgs.nixlore.dev>
In-Reply-To: <427768@nixpkgs.nixlore.dev>
References: <427768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427768#issuecomment-3109001027
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also didn't do any nuanced syscall filtering. Just `@system-service` ("A reasonable set of system calls used by common system services") and then revoking the two groups that systemd considers sensitive. Meilisearch could probably be restricted beyond this, but i know i can't and don't want to test all codepaths; so i didn't bother restricting it beyond what is "easy" to do with systemd.
