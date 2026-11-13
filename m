From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: 2608 -> 2612, fix updateScript
Date: Fri, 13 Nov 2026 09:22:20 +0000
Message-ID: <586798.c6849081734@nixpkgs.nixlore.dev>
In-Reply-To: <586798@nixpkgs.nixlore.dev>
References: <586798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586798#issuecomment-6849081734
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there's an oversight on my part, the update bot still won't work because it is not running on an aarch64 host, so it will error out before committing the changes

Yeah I poked at the logs why it wasn't updating like a year ago at this point, and vaguely remember seeing eval errors in the post-update check, that it wasn't available for x86_64-linux and that caused the autoupdate to always be marked as failed. Idk maybe it could be hacked around by eval'ing in an aarch64-linux context if meta.platforms only has aarch64-linux, but that wouldn't solve not being able to build it... long term yeah r-ryantm really should have aarch64 (or general multiarch) support somehow, but for now it kinda assumes and is centered around x86_64-linux if I understand correctly.
