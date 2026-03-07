From: "eprovst" <eprovst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multiviewer-for-f1: fix updateScript
Date: Sat, 07 Mar 2026 01:05:40 +0000
Message-ID: <497406.rc2898585907@nixpkgs.nixlore.dev>
In-Reply-To: <497406.rc2898539514@nixpkgs.nixlore.dev>
References: <497406@nixpkgs.nixlore.dev> <497406.rc2898539514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497406#discussion_r2898585907
X-GitHub-Login: eprovst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix

I also got errors after temporarily removing the line that was supposed to update the `id` part. Then again, I'm not too sure how I am supposed to properly run the test anyway... The version and hash update works in your testing?

As to the hardcoding of paths, I've seen other packages that simply assume their path is fixed. I agree though that keeping it in a variable is cleaner. Would `${builtins.substring 0 2 finalAttrs.pname}` work to eliminate at least all references to the actual name?
