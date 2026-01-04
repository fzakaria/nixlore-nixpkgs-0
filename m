From: "FZDSLR" <FZDSLR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-full: fix cross build with wayland support
Date: Sun, 04 Jan 2026 07:27:01 +0000
Message-ID: <475967.c3707821750@nixpkgs.nixlore.dev>
In-Reply-To: <475967@nixpkgs.nixlore.dev>
References: <475967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475967#issuecomment-3707821750
X-GitHub-Login: FZDSLR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI -- not a blocker -- the cross build is still missing ruby (we build ruby and pass `--enable-rubyinterp`; vim just can't find it probably because it's not on PATH).:
> 
> ```
> checking --enable-rubyinterp argument... yes
> checking --with-ruby-command argument... defaulting to ruby
> checking for ruby... no
> ```

Currently vim's configure script executes the `ruby` command found on the host system. All the configuration information obtained (header file paths, library paths, architecture details) pertains to the ruby configuration of the host platform, not the target platform. Check https://github.com/vim/vim/blob/master/src/configure.ac#L2096-L2189 for more details.

If we want cross-compiled Vim to support ruby features, modifications to the upstream vim's `configure.ac` may be required...
