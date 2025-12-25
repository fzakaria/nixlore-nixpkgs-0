From: "mmkaram" <mmkaram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dedoc: init at 0.2.8
Date: Thu, 25 Dec 2025 09:51:20 +0000
Message-ID: <453352.c3691244122@nixpkgs.nixlore.dev>
In-Reply-To: <453352@nixpkgs.nixlore.dev>
References: <453352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453352#issuecomment-3691244122
X-GitHub-Login: mmkaram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My lack of experience with building rust for nixpkgs is showing here. The newest version of dedoc (0.2.9) requires rustc 1.92. I believe the version packaged for nix right now is 1.89 or something, I assume the author of the package required the newer compiler for new features, but I found that doing this:
```nix
  postPatch = ''
    substituteInPlace Cargo.toml \
      --replace 'rust-version = "1.92"' 'rust-version = "1.89"'
  '';
```

actually gets it compile and run fine. Granted, now there are features that are probably missing, but unfortunately I don't know how else to solve this problem, I checked the rust section of the nixpkgs manual and couldn't find a solution there either.
