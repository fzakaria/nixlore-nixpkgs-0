From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-headless: fix signing on darwin
Date: Fri, 01 May 2026 12:54:53 +0000
Message-ID: <513225.rc3173223931@nixpkgs.nixlore.dev>
In-Reply-To: <513225.patch.1e1b09b9e825@nixpkgs.nixlore.dev>
References: <513225@nixpkgs.nixlore.dev> <513225.patch.1e1b09b9e825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513225#discussion_r3173223931
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix

The problem with the underlying bug is that it’s a non-deterministic impurity. So you can’t actually trivially test if this produces any meaningful change without being able to reproduce or verify that the particular build was going to be broken anyway.

Simply making any change to the drv will cause a rebuild that will likely work, regardless of this change.
