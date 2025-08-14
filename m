From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgdata: depends on insecure libsoup_2_4
Date: Thu, 14 Aug 2025 09:14:58 +0000
Message-ID: <433575.c3187692946@nixpkgs.nixlore.dev>
In-Reply-To: <433575@nixpkgs.nixlore.dev>
References: <433575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433575#issuecomment-3187692946
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> because of using gvfs which itself uses the new version of libsoup but depends on libgdata.

This only depends on libgdata when you enabled `googleSupport`, which is false by default.

https://github.com/NixOS/nixpkgs/blob/8cd4568957cf7141b74e32e3d87c6220c3390f20/pkgs/by-name/gv/gvfs/package.nix#L46

https://github.com/NixOS/nixpkgs/blob/8cd4568957cf7141b74e32e3d87c6220c3390f20/pkgs/by-name/gv/gvfs/package.nix#L113-L115

Note that [libgdata's upstream libsoup3 port MR](https://gitlab.gnome.org/GNOME/libgdata/-/merge_requests/49) has been stalled for years and is [known to cause issues](https://gitlab.gnome.org/GNOME/libgdata/-/merge_requests/49#note_1755194).
