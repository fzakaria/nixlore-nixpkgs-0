From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Navidrome: Unable to access library directories outside CWD
Date: Mon, 27 Jul 2026 02:14:09 +0000
Message-ID: <546083.c5086615789@nixpkgs.nixlore.dev>
In-Reply-To: <546083@nixpkgs.nixlore.dev>
References: <546083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546083#issuecomment-5086615789
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RossSmyth your workaround is problematic.

I do not see how it is problematic since the "filesystem" is a tmpfs pivot_root. There is nothing interesting there, and it is all destroyed upon the service stopping. It's pretty isolated to only things that are bindmounted. 

`/media` is another drive mounted. 

As I said there is a single line change that make it work. If you really need the unit file give me a moment and I'll dig it up. 

> I'm wondering if something is wrong in your database.

This is a brand-new server, so the database was literally just made. There is nothing in it. When the server is started for the first time it scans and immediately fails.
