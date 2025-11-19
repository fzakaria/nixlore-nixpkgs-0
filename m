From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] celluloid: disable youtubeSupport by default
Date: Wed, 19 Nov 2025 11:34:47 +0000
Message-ID: <463121.c3552209137@nixpkgs.nixlore.dev>
In-Reply-To: <463121@nixpkgs.nixlore.dev>
References: <463121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463121#issuecomment-3552209137
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we can discuss switching the default js parser for yt-dlp or something.

yt-dlp explicitly only enables deno support by default and users have to manually enable support for nodejs, bun, or quickjs. The reason is security and performance. Only deno has robust and feature-complete sandboxing to avoid any access to local files or the network.

For non-native components, you would need to use QuickJS, which has _really_ poor performance (according to upstream, [20-33 minutes](https://github.com/yt-dlp/yt-dlp/issues/14404#issuecomment-3330630263) compared to sub-second on deno).

See https://github.com/yt-dlp/yt-dlp/wiki/EJS for an overview. The high level-reasoning for the options is here: https://github.com/yt-dlp/yt-dlp/issues/15012#issuecomment-3521704359.
