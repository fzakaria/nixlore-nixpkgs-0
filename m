From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gephipy: init at 0.0.2
Date: Sat, 21 Mar 2026 19:31:32 +0000
Message-ID: <501711.rc2970047200@nixpkgs.nixlore.dev>
In-Reply-To: <501711.patch.7d3d9514ffea@nixpkgs.nixlore.dev>
References: <501711@nixpkgs.nixlore.dev> <501711.patch.7d3d9514ffea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501711#discussion_r2970047200
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gephipy/default.nix b/pkgs/development/python-modules/gephipy/default.nix

Patching is supposed to be done right after unpacking, and we have substitution helpers for simple replacements like here
```suggestion
  postPatch = ''
    substituteInPlace gephipy/gephipy.py "jvm.start()" 'jvm.start(gephi_jar_path="${gephi-toolkit}")'
  '';
```
