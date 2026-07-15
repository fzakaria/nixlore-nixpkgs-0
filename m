From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: stop adding `x-scheme-handler/clash{,-verge}=clash-verge.desktop` to `~/.config/mimeapps.list` while launching
Date: Wed, 15 Jul 2026 05:14:10 +0000
Message-ID: <539637.c4977092428@nixpkgs.nixlore.dev>
In-Reply-To: <539637@nixpkgs.nixlore.dev>
References: <539637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539637#issuecomment-4977092428
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some investigation, `MimeType=x-scheme-handler/clash;` declaration in the desktop file should be enough. `~/.config/mimeapps.list` is meant for [user overrides](https://specifications.freedesktop.org/mime-apps/latest/file.html), and applications should not proactively write to it.
I think you could report this issue or make a pr to upstream.
