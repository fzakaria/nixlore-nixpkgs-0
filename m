From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rex-terminal, rex-server, rex-terminfo: init
Date: Thu, 03 Dec 2026 20:02:35 +0000
Message-ID: <597185.rc4790685832@nixpkgs.nixlore.dev>
In-Reply-To: <597185.r6177495905@nixpkgs.nixlore.dev>
References: <597185@nixpkgs.nixlore.dev> <597185.r6177495905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597185#discussion_r4790685832
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rex-terminfo/package.nix b/pkgs/by-name/re/rex-terminfo/package.nix
> @@ -0,0 +1,63 @@
> +{

We want the terminfo to stay in sync with the server. I suggest turning `rex-terminfo` into `passthru.terminfo` in `rex-server` and putting a `"terminfo": "<sha256>"` line in `release.json`.

Then the `rex-server` update script can fetch that hash along with the rest and `rex-terminal` can use `rex-server.terminfo`
