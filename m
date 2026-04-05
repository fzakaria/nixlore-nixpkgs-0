From: "apteryks" <apteryks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MakeMKV: does not launch with application icon
Date: Sun, 05 Apr 2026 09:11:58 +0000
Message-ID: <481571.c4188579857@nixpkgs.nixlore.dev>
In-Reply-To: <481571@nixpkgs.nixlore.dev>
References: <481571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481571#issuecomment-4188579857
X-GitHub-Login: apteryks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I packaged makemkv in the nonguix Guix channel (https://gitlab.com/nonguix/nonguix/-/merge_requests/853), and came up with a fix for this; apparently in Qt 5 applications needed to explicitly call setDesktopFileName with the name of their desktop file for the app-id to be provided correctly.

See the patch: https://gitlab.com/nonguix/nonguix/-/blob/2d1f3691546f007c7cd96ae87e4e970fed789182/nongnu/packages/patches/makemkv-app-id.patch
