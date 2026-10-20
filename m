From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] fluxer-server: init at 0-unstable-2026-10-25
Date: Tue, 20 Oct 2026 14:02:18 +0000
Message-ID: <569846.rc4325860899@nixpkgs.nixlore.dev>
In-Reply-To: <569846.patch.d51d7bb61b3b@nixpkgs.nixlore.dev>
References: <569846@nixpkgs.nixlore.dev> <569846.patch.d51d7bb61b3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569846#discussion_r4325860899
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

Without `recurseIntoAttrs` (like the line above), none of this is built by Hydra. But imo instead of doing that, either (a) put each package into its own `pkgs/by-name/fl/fluxer-*/package.nix` and `inherit (fluxer-api) version src;`, or (b) change this to `inherit (callPackage ../servers/web-apps/fluxer { }) fluxer-admin fluxer-api fluxer-...` .
