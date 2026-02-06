From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/uwsm: Could not find entry
Date: Fri, 06 Feb 2026 13:36:53 +0000
Message-ID: <485123.c3860517409@nixpkgs.nixlore.dev>
In-Reply-To: <485123@nixpkgs.nixlore.dev>
References: <485123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485123#issuecomment-3860517409
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@fufexan](https://github.com/fufexan) would you be able to take a look at this, in regards to [9128dd3](https://github.com/NixOS/nixpkgs/commit/9128dd3103ce1305cd8e2d4dde2f249608447b4c)
> 
> It seems [65a8d3d](https://github.com/NixOS/nixpkgs/commit/65a8d3d7b679ab1a091146c3dff072f2e92b678c) breaks your change

Breaks as in uwsm refusing to run due to missing session files, or eval breaking?

If it's the former, I'll add an informational message in the `withUWSM` option warning users to enable displayManager. The other approach would be for us to set `XDG_DATA_DIRS` with a populated `desktops` entry ourselves.
