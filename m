From: "msackman" <msackman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: roundcube: skin css is not compiled
Date: Mon, 19 Oct 2026 14:20:55 +0000
Message-ID: <573585.c6269476003@nixpkgs.nixlore.dev>
In-Reply-To: <573585@nixpkgs.nixlore.dev>
References: <573585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573585#issuecomment-6269476003
X-GitHub-Login: msackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I finally got to the bottom of this, and it is my fault. It turns out roundcube only uses `styles.min.css` if PHP's `filemtime()` of that file is non-zero. The way that I was building my container images, was setting the mtime of all files to 0. Roundcube has the code `if ($fs = @filemtime(...))` so it's also using this to test to see if the file exists or not. In my case, because the mtime is 0, it decides the file doesn't exist, so it falls back to trying to use `styles.css`, which **really** doesn't exist. Hence the problem I'm seeing. I've changed the way I build my container images so that now all files have mtime of 1, and the issue has now gone away.
Sorry for wasting your time.
