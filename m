From: "agilesteel" <agilesteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herdr: point notify-send at libnotify store path
Date: Thu, 29 Oct 2026 09:44:11 +0000
Message-ID: <580423.r5695687313@nixpkgs.nixlore.dev>
In-Reply-To: <580423@nixpkgs.nixlore.dev>
References: <580423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580423#pullrequestreview-5695687313
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built on x86_64-linux: `herdr --version` → 0.9.5, closure contains libnotify-0.8.8 and the binary's call site is the store path. Upstream source matches the description (`NotFound → Ok(false)`, caller only `warn!`s on `Err`), and the diff is identical to numtide/llm-agents.nix#8325.

One correction for the record: the closure grows from 81 MB to 115 MB (+42%), not just "by libnotify" — glib (16 MB), gdk-pixbuf and the image libs come along. I think that's acceptable given the `--prefix PATH` downsides you describe, but it should be stated in the PR body.

Nits, non-blocking:
- `"${libnotify}/bin/notify-send"` → `${lib.getExe' libnotify "notify-send"}` is the preferred form.
- The 4-line comment could be one line; the commit message already has the full story.

Assisted-by: Claude Fable 5.1 (claude-fable-5-1)

Reviewed-by: agilesteel <agilesteel@users.noreply.github.com>
