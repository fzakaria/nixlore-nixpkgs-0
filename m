From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winboat: init at 0.8.7
Date: Thu, 16 Oct 2025 07:03:18 +0000
Message-ID: <451068.rc2434797347@nixpkgs.nixlore.dev>
In-Reply-To: <451068.patch.4fdc48ee7d9f@nixpkgs.nixlore.dev>
References: <451068@nixpkgs.nixlore.dev> <451068.patch.4fdc48ee7d9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451068#discussion_r2434797347
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winboat/package.nix b/pkgs/by-name/wi/winboat/package.nix

I think this isn't the best way to do this. Ideally you would build the guest server in its own derivation (guestDrv) and perhaps even rely on the cross infrastructure of nixpkgs (i.e. using `pkgsCross`).

Additionally, `BUILD_TIMESTAMP` should be set using [SOURCE_DATE_EPOCH](https://reproducible-builds.org/docs/source-date-epoch/) as the time reference to make the build more reproducible (i.e. `export BUILD_TIMESTAMP=$(date --utc --date=@$SOURCE_DATE_EPOCH "+%Y-%m-%dT%H:%M:%S")`)
