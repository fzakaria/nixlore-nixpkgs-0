From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs: /run/user/1000/emacs owned by root:
Date: Wed, 03 Sep 2025 21:15:44 +0000
Message-ID: <439877.c3250832889@nixpkgs.nixlore.dev>
In-Reply-To: <439877@nixpkgs.nixlore.dev>
References: <439877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439877#issuecomment-3250832889
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that if `/run/user/1000` is altered by your `emacs` process, it must be run not with a pristine root session, but one that carries environment varibles from the main user (whose User ID is 1000). Namely, `XDG_RUNTIME_DIR`, which points to (you name it) `/run/user/1000`.

I suggest trying with a pristine root environment, which should be possible simply by running `su -` instead of `su root`.

Also, I would suggest editing the file with a normal user, and leverage TRAMP’s ability to use `sudo` et al. to write to a protected file¹.

¹: https://www.gnu.org/software/emacs/manual/html_node/tramp/Quick-Start-Guide.html#Using-su_002c-sudo_002c-doas_002c-run0_002c-androidsu-and-sg

Hope that it helps!
