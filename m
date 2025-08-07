From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: Fix dangling symlinks build failure
Date: Thu, 07 Aug 2025 23:03:03 +0000
Message-ID: <426971.r3099014093@nixpkgs.nixlore.dev>
In-Reply-To: <426971@nixpkgs.nixlore.dev>
References: <426971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426971#pullrequestreview-3099014093
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> If someone understands our Ruby infrastructure well enough to figure out where the dangling symlink /nix/store/3dk342zzl3s5v5jgaj4xh0abxq5mabdc-ruby3.3-vagrant-2.4.3/nix-support/gem-meta/spec → /build/vagrant-2.4.3/vagrant.gemspec is coming from, I welcome any advice on cleaning it up properly

I know next to nothing of ruby, but a quick grep found where that comes from, https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ruby-modules/gem/gem-post-build.rb#L30 : 
```
meta = "#{out}/nix-support/gem-meta"
FileUtils.mkdir_p(meta)
FileUtils.ln_s(gemspec_path, "#{meta}/spec")
```

That can probably be updated to copy the file if it's in /build or something.

With that said, I agree just disabling the check first is a sensible thing to do until a proper fix is available.

Reviewed-by: martinetd <martinetd@users.noreply.github.com>
