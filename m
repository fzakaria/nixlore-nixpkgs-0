From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lycheeslicer: add x-scheme-handler MIME type
Date: Mon, 03 Aug 2026 10:29:16 +0000
Message-ID: <548756.rc3703137563@nixpkgs.nixlore.dev>
In-Reply-To: <548756.patch.b62414de6b03@nixpkgs.nixlore.dev>
References: <548756@nixpkgs.nixlore.dev> <548756.patch.b62414de6b03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548756#discussion_r3703137563
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/lycheeslicer/package.nix b/pkgs/by-name/ly/lycheeslicer/package.nix
> @@ -24,7 +24,10 @@ let
>      noDisplay = false;
>      exec = "lycheeslicer";

Adding `x-scheme-handler/lycheeslicer` to `mimeTypes` likely won’t work as intended unless the desktop entry’s `Exec` includes a field code (e.g. `%U`) so the URL is actually passed to the app. In nixpkgs, other `x-scheme-handler/*` desktop items typically use `%U` (e.g. `logseq`, `transgui`, `zotero`).
