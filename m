From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: bcachefs-tools
Date: Thu, 22 Oct 2026 19:00:11 +0000
Message-ID: <458071.c6348864447@nixpkgs.nixlore.dev>
In-Reply-To: <458071@nixpkgs.nixlore.dev>
References: <458071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458071#issuecomment-6348864447
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can possibly fix the issue if we install the shell completions synchronously, I have a commit on my branch [siraben@7883436](https://github.com/siraben/nixpkgs/commit/78834364dbf18d73329e454b51599889e12f887d) . patchelf previously could find an executable that is still busy and fail with ETXTBSY.

interesting - though it's not obvious to me where the race is, wouldn't `preFixup` always be after `postInstall` has completed?
