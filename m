From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telepresence: remove
Date: Fri, 29 Aug 2025 19:39:06 +0000
Message-ID: <435787.rc2310995844@nixpkgs.nixlore.dev>
In-Reply-To: <435787.rc2310901306@nixpkgs.nixlore.dev>
References: <435787@nixpkgs.nixlore.dev> <435787.rc2310901306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435787#discussion_r2310995844
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2169,6 +2169,7 @@ mapAliases {
>    teleport_13 = throw "teleport 13 has been removed as it is EOL. Please upgrade to Teleport 14 or later"; # Added 2024-05-26
>    teleport_14 = throw "teleport 14 has been removed as it is EOL. Please upgrade to Teleport 15 or later"; # Added 2024-10-18
>    teleport_15 = throw "teleport 15 has been removed as it is EOL. Please upgrade to Teleport 16 or later"; # Added 2025-03-28
> +  telepresence = throw "telepresence 1 is from 2020 and is unmaintained, consider upgrading to telepresence2."; # added 2025-08-21

See https://github.com/NixOS/nixpkgs/issues/432257: I think that blowing up the runtime behaviour of people on unstable without causing them an evaluation failure first is rude. It's also rude to let people upgrade their config and not have it blow up at evaluation time. Thus the correct time to change the alias to link directly rather than error is 26.05 (yeah..).
