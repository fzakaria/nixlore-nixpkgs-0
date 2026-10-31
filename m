From: "blimbus" <blimbus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.filesystem.listFilesRecursiveCond: init
Date: Sat, 31 Oct 2026 22:55:54 +0000
Message-ID: <481379.c6550253666@nixpkgs.nixlore.dev>
In-Reply-To: <481379@nixpkgs.nixlore.dev>
References: <481379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481379#issuecomment-6550253666
X-GitHub-Login: blimbus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stole this to use in my flake as soon as I saw the pr mentioned a while back, I've found applying condition to subpath instead of filename gives me more options for filtering as you can still get the filename out of subpath as well as parent directory names. I use it to block out whole import paths with a "_" prefix at whatever level I want instead of naming every file in that tree. I know this pr has been sitting for a while so feel free to ignore me if I am just adding noise.

`if type == "regular" && condition filename then
  [ subpath ]`
becomes
`if type == "regular" && condition subpath then
  [ subpath ]`
