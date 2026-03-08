From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lakefs: init at 1.79.0
Date: Sun, 08 Mar 2026 23:22:28 +0000
Message-ID: <493539.rc2902590403@nixpkgs.nixlore.dev>
In-Reply-To: <493539.patch.85744ca11da6@nixpkgs.nixlore.dev>
References: <493539@nixpkgs.nixlore.dev> <493539.patch.85744ca11da6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493539#discussion_r2902590403
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lakefs/package.nix b/pkgs/by-name/la/lakefs/package.nix

You should be able to move this directly into the main derivation and then refer to it via `finalAttrs.webui`. This would make it easier for others to override it using `lakefs.overrideAttrs { webui = ...; }`. You should be able to inline the entire `if ... let` this way.
