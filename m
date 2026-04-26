From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man-db/groff: manpages rendering much slower after recent nixpkgs bump
Date: Sun, 26 Apr 2026 13:00:32 +0000
Message-ID: <513348.c4322080546@nixpkgs.nixlore.dev>
In-Reply-To: <513348@nixpkgs.nixlore.dev>
References: <513348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513348#issuecomment-4322080546
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the added context, @thiagokokada.

A few things that could help getting a clearer picture:

* Run groff with the `-V` option to display the command pipe that groff is using to render the manpage and then timing each command in the pipe individually.
* Check whether `preconv` is linked to uchardet: `ldd $(which preconv)`
* Are there any groff related variables in your environment, e.g. `env | grep GROFF`

For what it's worth I've been running groff 1.24.1 on macOS aarch64 for quite some time now and have not noticed any performance regression. I have to admit though that I haven't switched to nixos-unstable yet, so I wonder whether the regression is caused by a combination of updates.
