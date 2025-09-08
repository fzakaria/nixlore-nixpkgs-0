From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Mon, 08 Sep 2025 13:59:48 +0000
Message-ID: <431820.c3266473171@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3266473171
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a lot of discussion here about how. Symlinks (which would imply dropping all support for Windows older than Win 10), patching every package, writing wrappers around each application, or hooks (I don't know how that delay load hook would work when I zip up these files and ship them to a Windows user?). All of that on top of post-install scripts that move the files around. I can't speak to all code, but I know the applications I use do not ever call LoadLibrary directly. So if there is patching to be done it wouldn't be at their level but somewhere in what the linker is generating.

But it doesn't seem the question of why has been answered. Why should all of this effort be expended just to move files into subdirectories that you think are correct? What makes that solution superior to a Windows build than sticking with what their systems are familiar with? All of these proposals are significantly complex and introduce a significant amount of error points that should be justified by some benefit. What are those benefits? Adhering to Unix filesystem layouts doesn't seem like it's a benefit to the end Windows system, and the location of the files does not appear to affect anyone using nixpkgs outside of the cross-build MinGW targets. So I'm still unclear on why all of this effort should be undertaken.
